import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';

class VoterDetailsDialog extends StatelessWidget {
  final VoterData voter;

  const VoterDetailsDialog({super.key, required this.voter});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(context),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(
                      Icons.person_outline, 'Personal Information'),
                  _buildInfoTile('Full Name', voter.name),
                  _buildInfoTile('Age', voter.age),
                  _buildInfoTile('Gender', voter.gender),
                  _buildInfoTile('Father\'s Name', voter.fatherName),
                  _buildInfoTile('Relation Type', voter.relationType),
                  _buildInfoTile('Relation Name', voter.relationName),
                  const SizedBox(height: 24.0),
                  _buildSectionHeader(
                      Icons.location_on_outlined, 'Address Information'),
                  _buildInfoTile('State', voter.state),
                  _buildInfoTile('District', voter.district),
                  _buildInfoTile('City', voter.city),
                  _buildInfoTile('Assembly Constituency',
                      voter.assemblyConstituency),
                  _buildInfoTile(
                      'Parliamentary Constituency',
                      voter.parliamentaryConstituency),
                  _buildInfoTile('Part Number', voter.partNumber),
                  _buildInfoTile('Part Name', voter.partName),
                  _buildInfoTile('Polling Station', voter.pollingStation),
                  _buildInfoTile('Address', voter.address),
                  const SizedBox(height: 24.0),
                  _buildSectionHeader(
                      Icons.info_outline, 'Additional Information'),
                  _buildInfoTile('Data Source', voter.dataSource),
                  _buildInfoTile('Added On', voter.addedOn),
                ],
              ),
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      decoration: const BoxDecoration(
        color: Color(0xFF4F46E5),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Voter Details',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 4.0),
          Text(
            'EPIC No: ${voter.epicNo}',
            style: TextStyle(color: Colors.white.withOpacity(0.8)),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: _getVoterDetailsAsString()))
                    .then((_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Details copied to clipboard!')),
                  );
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F46E5),
              ),
              child: const Text('Copy Details', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[700]),
          const SizedBox(width: 8.0),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12.0, color: Colors.grey[600]),
          ),
          const SizedBox(height: 4.0),
          Text(
            value.isNotEmpty ? value : 'N/A',
            style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  String _getVoterDetailsAsString() {
    // ... (copy logic remains the same)
    return '''
    Voter Details
    EPIC No: ${voter.epicNo}
    Status: ${voter.isDisabled}

    Personal Information
    Full Name: ${voter.name}
    Age: ${voter.age}
    Gender: ${voter.gender}
    Father\'s Name: ${voter.fatherName}
    Relation Type: ${voter.relationType}
    Relation Name: ${voter.relationName}

    Address Information
    State: ${voter.state}
    District: ${voter.district}
    City: ${voter.city}
    Assembly Constituency: ${voter.assemblyConstituency}
    Parliamentary Constituency: ${voter.parliamentaryConstituency}
    Part Number: ${voter.partNumber}
    Part Name: ${voter.partName}
    Polling Station: ${voter.pollingStation}
    Address: ${voter.address}

    Additional Information
    Data Source: ${voter.dataSource}
    Added On: ${voter.addedOn}
    ''';
  }
}
