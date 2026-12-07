import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';


class KTextField extends StatelessWidget {
  final String label;
  final String id;
  final String? hint;
  final bool showTitle;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Function(String?)? onSubmitted;
  final FormFieldValidator<String>? validator;

  const KTextField(
      {super.key,
      required this.label,
        this.hint,
      required this.id,
        this.isRequired = true,
      this.controller,
      this.showTitle = true,
      this.prefixIcon,
      this.focusNode,
      this.onSubmitted,
      this.initialValue,this.validator,
      this.onChanged});

 final bool  isRequired ;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) Text(label),
        if (showTitle)
          const SizedBox(
            height: 5,
          ),
        FormBuilderTextField(

          initialValue: initialValue,
          focusNode: focusNode,

          onSubmitted: onSubmitted,
          onChanged: onChanged,
          validator: validator?? (value) {
            if(!isRequired) return null;
            if (value == null) return "$label can not be empty";
            return null;
          },
          controller: controller,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.all(12),
            isDense: true,
            labelText: showTitle ? null : label,
            prefixIcon: prefixIcon,
            prefixIconColor: Colors.blue,
            hintText: hint??label,
            hintStyle: TextStyle(color: Colors.grey),
            border: const OutlineInputBorder(),
          ),
          name: id,
        ),
      ],
    );
  }
}

class KTextFieldUpperCase extends StatelessWidget {
  final String label;
  final String? hint;
  final String id;
  final bool showTitle;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Function(String?)? onSubmitted;
  final FormFieldValidator<String>? validator;

  const KTextFieldUpperCase(
      {super.key,
      required this.label,
       this.hint,
      required this.id,
        this.isRequired = true,
      this.controller,
      this.showTitle = true,
      this.prefixIcon,
      this.focusNode,
      this.onSubmitted,
      this.initialValue,this.validator,
      this.onChanged});

 final bool  isRequired ;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) Text(label),
        if (showTitle)
          const SizedBox(
            height: 5,
          ),
        FormBuilderTextField(
inputFormatters: [
  UpperCaseText()
],
          initialValue: initialValue,
          focusNode: focusNode,

          onSubmitted: onSubmitted,
          onChanged: onChanged,
          validator: validator?? (value) {
            if(!isRequired) return null;
            if (value == null) return "$label can not be empty";
            return null;
          },
          controller: controller,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.all(12),
            isDense: true,
            labelText: showTitle ? null : label,
            prefixIcon: prefixIcon,
            prefixIconColor: Colors.blue,
            hintText: hint,
hintStyle: TextStyle(color: Colors.grey),
            border: const OutlineInputBorder(),
          ),
          name: id,
        ),
      ],
    );
  }
}


class KTextFieldPassWord extends StatelessWidget {
  final String title;
  final String id;
  final bool showTitle;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Function(String?)? onSubmitted;
  final FormFieldValidator<String>? validator;

  const KTextFieldPassWord(
      {super.key,
      required this.title,
      required this.id,
        this.isRequired = true,
      this.controller,
      this.showTitle = true,
      this.prefixIcon,
      this.focusNode,
      this.onSubmitted,
      this.initialValue,this.validator,
      this.onChanged});

 final bool  isRequired ;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) Text(title),
        if (showTitle)
          const SizedBox(
            height: 5,
          ),
        FormBuilderTextField(

          initialValue: initialValue,
          focusNode: focusNode,
         obscureText: true,
          onSubmitted: onSubmitted,
          onChanged: onChanged,
          validator: validator?? (value) {
            if(!isRequired) return null;
            if (value == null) return "$title can not be empty";
            return null;
          },
          controller: controller,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.all(12),
            isDense: true,
            labelText: showTitle ? null : title,
            prefixIcon: prefixIcon,
            prefixIconColor: Colors.blue,
            hintText: title,
            border: const OutlineInputBorder(),
          ),
          name: id,
        ),
      ],
    );
  }
}

class KDropDown extends StatelessWidget {
  final List<String> children;
  final String title;
  final String id;

  const KDropDown(
      {super.key,
      required this.children,
      required this.title,
      required this.id});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(
          height: 5,
        ),
        FormBuilderDropdown(
            decoration: InputDecoration(
                contentPadding: const EdgeInsets.all(12),
                isDense: true,
                border: const OutlineInputBorder(),
                labelText: title,
                constraints:
                    const BoxConstraints(maxHeight: 100, maxWidth: 200)),
            name: id,
            validator: FormBuilderValidators.username(),
            items: children.map((element) {
              return DropdownMenuItem(
                  value: element.toLowerCase(), child: Text(element));
            }).toList()),
      ],
    );
  }
}

class KDropDown2 extends StatelessWidget {
  final List<Map> children;
  final String title;
  final String id;
  final Function(Object?)? onChanged;
  final Object? initialValue;

  final bool showTitle;

  const KDropDown2(
      {super.key,
      required this.children,
      required this.title,
        this.showTitle = true,
      required this.id,
      this.onChanged,
      this.initialValue});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      if(showTitle)  Text(title),
        if(showTitle)  const SizedBox(
          height: 5,
        ),
        FormBuilderDropdown(
            initialValue: initialValue,
            validator: (value) {
              if (value == null) return "$title can not be empty";
              return null;
            },
            onChanged: onChanged,
            decoration: InputDecoration(
                contentPadding: const EdgeInsets.all(12),
                isDense: true,
                border: const OutlineInputBorder(), labelText: showTitle?null:title
            ),
            name: id,
            items: children.map((element) {
              return DropdownMenuItem(
                  value: element['id'] , child: Text(element['name']));
            }).toList()),
      ],
    );
  }
}

class KDropDownCode extends StatelessWidget {
  final List<Map> children;
  final String title;
  final String id;
  final Function(Object?)? onChanged;
  final Object? initialValue;

  final bool showTitle;

  const KDropDownCode(
      {super.key,
        required this.children,
        required this.title,
        this.showTitle = true,
        required this.id,
        this.onChanged,
        this.initialValue});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(showTitle)  Text(title),
        if(showTitle)  const SizedBox(
          height: 5,
        ),
        FormBuilderDropdown(
            initialValue: initialValue,
            validator: (value) {
              if (value == null) return "$title can not be empty";
              return null;
            },
            onChanged: onChanged,
            decoration: InputDecoration(
                contentPadding: const EdgeInsets.all(12),
                isDense: true,
                border: const OutlineInputBorder(), labelText: showTitle?null:title
            ),
            name: id,
            items: children.map((element) {
              return DropdownMenuItem(
                  value: element['code'] , child: Text(element['name']));
            }).toList()),
      ],
    );
  }
}



class KDate extends StatelessWidget {
  final String title;
  final String id;
  final DateTime? initialValue;
  final Function(Object?)? onChanged;

  const KDate(
      {super.key, this.title = "Date", this.id = "date", this.onChanged,this.initialValue});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(
          height: 5,
        ),
        FormBuilderDateTimePicker(
          initialValue:initialValue?? DateTime.now(),
          name: id,
          inputType: InputType.date,
          decoration: const InputDecoration(
              contentPadding: EdgeInsets.all(8),
              isDense: true,
              prefixIcon: Icon(
                Icons.date_range,
              ),
              border: OutlineInputBorder(),
              hintText: "Date"),
        ),
      ],
    );
  }
}

class  UpperCaseText extends TextInputFormatter{
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(text: newValue.text.toUpperCase(),selection: newValue.selection);
  }

}
