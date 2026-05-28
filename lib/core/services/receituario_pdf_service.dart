import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../data/repositories/receituario_repository.dart';
import '../database/app_database.dart';
import 'vet_perfil_service.dart';

class ReceituarioPdfService {
  static Future<Uint8List> generate({
    required ReceituarioComItens receituario,
    required PetsTableData pet,
    required ClientesTableData cliente,
    required VetPerfil perfil,
  }) async {
    final pdf = pw.Document();
    final fmt = DateFormat('dd/MM/yyyy', 'pt_BR');
    final dataConsulta = fmt.format(receituario.receituario.criadoEm);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.symmetric(horizontal: 40, vertical: 32),
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      perfil.nome,
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      perfil.especialidade,
                      style: const pw.TextStyle(fontSize: 11),
                    ),
                    if (perfil.crmv.isNotEmpty)
                      pw.Text(
                        'CRMV: ${perfil.crmv}',
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                    if (perfil.mapa.isNotEmpty)
                      pw.Text(
                        'MAPA: ${perfil.mapa}',
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                    if (perfil.telefone.isNotEmpty)
                      pw.Text(
                        'Fone: ${perfil.telefone}',
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                    if (perfil.email.isNotEmpty)
                      pw.Text(
                        'E-mail: ${perfil.email}',
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 8),
            pw.Divider(),
            pw.SizedBox(height: 8),
            _infoRow('Tutor', cliente.nome),
            pw.Row(
              children: [
                pw.Expanded(child: _infoRow('Paciente', pet.nome)),
                pw.Expanded(
                  child: _infoRow(
                    'Espécie',
                    pet.especie == 'gato' ? 'Felino' : 'Canino',
                  ),
                ),
              ],
            ),
            pw.Row(
              children: [
                pw.Expanded(child: _infoRow('Raça', pet.raca ?? 'SRD')),
                if (pet.peso != null)
                  pw.Expanded(
                    child: _infoRow(
                      'Peso',
                      '${pet.peso!.toStringAsFixed(1)} kg',
                    ),
                  ),
              ],
            ),
            _infoRow('Data', dataConsulta),
            pw.SizedBox(height: 16),
            pw.Divider(),
            pw.SizedBox(height: 12),
            if (receituario.receituario.viaAdministracao != null)
              pw.Text(
                receituario.receituario.viaAdministracao!,
                style: pw.TextStyle(
                  fontSize: 13,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            pw.SizedBox(height: 12),
            ...receituario.itens.asMap().entries.map((entry) {
              final i = entry.key + 1;
              final item = entry.value;
              final posologia = [
                item.dose,
                if (item.frequencia != null) item.frequencia!,
                if (item.duracao != null) 'por ${item.duracao}',
              ].join(' · ');
              return pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 10),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      '$i. ',
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            item.medicamento,
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          pw.Text(
                            posologia,
                            style: const pw.TextStyle(fontSize: 12),
                          ),
                          if (item.observacoes != null)
                            pw.Text(
                              item.observacoes!,
                              style: pw.TextStyle(
                                fontSize: 11,
                                color: PdfColors.grey700,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
            if (receituario.receituario.observacoes != null) ...[
              pw.SizedBox(height: 8),
              pw.Divider(),
              pw.SizedBox(height: 8),
              pw.Text(
                'Observações:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(
                receituario.receituario.observacoes!,
                style: const pw.TextStyle(fontSize: 12),
              ),
            ],
            pw.Spacer(),
            pw.Divider(),
            pw.SizedBox(height: 32),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    pw.Container(
                      width: 180,
                      height: 1,
                      color: PdfColors.black,
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      perfil.nome,
                      style: const pw.TextStyle(fontSize: 11),
                    ),
                    pw.Text(
                      'CRMV: ${perfil.crmv}',
                      style: const pw.TextStyle(fontSize: 11),
                    ),
                    if (perfil.mapa.isNotEmpty)
                      pw.Text(
                        'MAPA: ${perfil.mapa}',
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return pdf.save();
  }

  static pw.Widget _infoRow(String label, String value) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 2),
        child: pw.Row(
          children: [
            pw.Text(
              '$label: ',
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 12,
              ),
            ),
            pw.Text(value, style: const pw.TextStyle(fontSize: 12)),
          ],
        ),
      );
}
