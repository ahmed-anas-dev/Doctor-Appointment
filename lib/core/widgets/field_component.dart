import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

  class FieldComponent extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final bool isPassword;
  final String?Function(String?)?validator;

  const FieldComponent({
    super.key,
    required this.hint,
    required this.controller,
    this.isPassword = false,
    this.validator
  });

  @override
  State<FieldComponent> createState() => _FieldComponentState();
}

class _FieldComponentState extends State<FieldComponent> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      controller: widget.controller,
    
      obscureText: widget.isPassword ? context.watch<AuthCubit>().isseleted : false,
    
      decoration: InputDecoration(
        hintText: widget.hint,
        filled: true,
        fillColor: const Color.fromRGBO(253, 253, 253, 1),
    
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                     context.read<AuthCubit>().togglePassword();
    
                  });
                },
                icon: context.watch<AuthCubit>().isseleted
                    ? const Icon(Icons.visibility_off)
                    : const Icon(Icons.visibility),
              )
            : null,
    
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
    
        enabledBorder: OutlineInputBorder(
          borderSide:
              const BorderSide(color: Color.fromRGBO(253, 253, 253, 1)),
          borderRadius: BorderRadius.circular(10),
        ),
    
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}