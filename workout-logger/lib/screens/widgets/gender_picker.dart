import 'package:material_ui/material_ui.dart';
import '../../data/body_figure.dart';

class GenderPicker extends StatelessWidget {
  const GenderPicker({super.key, required this.value, required this.onChanged});
  final UserGender value;
  final ValueChanged<UserGender>? onChanged;

  @override
  Widget build(BuildContext context) => InputDecorator(
    decoration: InputDecoration(
      labelText: 'Género (opcional)',
      enabled: onChanged != null,
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<UserGender>(
        value: value,
        isExpanded: true,
        items: const [
          DropdownMenuItem(value: UserGender.male, child: Text('Hombre')),
          DropdownMenuItem(value: UserGender.female, child: Text('Mujer')),
          DropdownMenuItem(
            value: UserGender.preferNotToSay,
            child: Text('Prefiero no decirlo'),
          ),
        ],
        onChanged: onChanged == null
            ? null
            : (value) {
                if (value != null) onChanged!(value);
              },
      ),
    ),
  );
}
