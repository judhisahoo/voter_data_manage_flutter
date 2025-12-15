import 'package:flutter/material.dart';

class VoterFilterPanel extends StatefulWidget {
  final Function(Map<String, String> filters) onApplyFilters;

  const VoterFilterPanel({super.key, required this.onApplyFilters});

  @override
  State<VoterFilterPanel> createState() => _VoterFilterPanelState();
}

class _VoterFilterPanelState extends State<VoterFilterPanel> {
  bool _isAdvancedFilterVisible = false;

  // Dropdown options (using API-friendly values)
  final List<String> _sortByOptions = ['createdAt', 'epic_no', 'name', 'state', 'age'];
  final List<String> _orderOptions = ['desc', 'asc'];
  final List<String> _stateOptions = [
    'All States',
    'Gujurat',
    'odisha',
    'delhi',
    'Maharastra',
    'Karnataka',
    'Panjab',
    'Bihar'
  ];
  final List<String> _genderOptions = ['All Genders', 'Male', 'Female'];
  final List<String> _recordsPerPageOptions = ['5', '10', '20', '30', '40'];

  // Selected values
  String? _selectedSortBy;
  String? _selectedOrder;
  String? _selectedState;
  String? _selectedGender;
  String? _selectedRecordsPerPage;

  @override
  void initState() {
    super.initState();
    _resetFilters();
  }

  void _resetFilters() {
    setState(() {
      _selectedSortBy = _sortByOptions.first;
      _selectedOrder = _orderOptions.first;
      _selectedState = _stateOptions.first;
      _selectedGender = _genderOptions.first;
      _selectedRecordsPerPage = _recordsPerPageOptions[1]; // Default to 10
    });
  }

  void _applyFilters() {
    final filters = {
      'sortBy': _selectedSortBy!,
      'sortOrder': _selectedOrder!,
      'state': _selectedState == 'All States' ? '' : _selectedState!,
      'gender': _selectedGender == 'All Genders' ? '' : _selectedGender!,
      'limit': _selectedRecordsPerPage!,
    };
    widget.onApplyFilters(filters);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Quick Search by name, EPIC number..',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            InkWell(
              onTap: () {
                setState(() {
                  _isAdvancedFilterVisible = !_isAdvancedFilterVisible;
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    const Icon(Icons.filter_list, color: Colors.blueAccent),
                    const SizedBox(width: 8.0),
                    const Text(
                      'Advanced Filters',
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(_isAdvancedFilterVisible
                        ? Icons.arrow_drop_up
                        : Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),
            if (_isAdvancedFilterVisible)
              const Divider(height: 24.0, thickness: 1.0),
            Visibility(
              visible: _isAdvancedFilterVisible,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _buildDropdown(
                            'Sort By', _sortByOptions, _selectedSortBy,
                            (val) => setState(() => _selectedSortBy = val)),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: _buildDropdown(
                            'Order', _orderOptions, _selectedOrder,
                            (val) => setState(() => _selectedOrder = val)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    children: [
                      Expanded(
                        child: _buildDropdown(
                            'State', _stateOptions, _selectedState,
                            (val) => setState(() => _selectedState = val)),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: _buildDropdown(
                            'Gender', _genderOptions, _selectedGender,
                            (val) => setState(() => _selectedGender = val)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  _buildDropdown(
                      'Records Per Page',
                      _recordsPerPageOptions,
                      _selectedRecordsPerPage,
                      (val) => setState(() => _selectedRecordsPerPage = val)),
                  const SizedBox(height: 24.0),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _resetFilters,
                          child: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _applyFilters,
                          child: const Text('Apply'),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String? selectedValue,
    void Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8.0),
        DropdownButtonFormField<String>(
          value: selectedValue,
          items: items
              .map((label) => DropdownMenuItem(
                    value: label,
                    child: Text(label),
                  ))
              .toList(),
          onChanged: onChanged,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          ),
        ),
      ],
    );
  }
}
