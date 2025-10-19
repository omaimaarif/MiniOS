import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class TimePicker extends StatefulWidget {
  const TimePicker({super.key});

  @override
  State<TimePicker> createState() => _TimePickerState();
}

class _TimePickerState extends State<TimePicker> {
  TimeOfDay? time= const TimeOfDay(hour: 12, minute: 12);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFF2B3941),

    body: Padding(
      padding:  EdgeInsets.only(top: 3),
      child: InkWell(
          onTap: ()async{
            TimeOfDay? newTime= await showTimePicker(
                context: context,
                initialTime: time!);
            if(newTime!=null){
              setState(() {
                time=newTime;
              });
            }
          },
            child:

                Container(
                  child: Column(
                    children: [
                      Text(
                        '${time!.hour.toString()}: ${time!.minute.toString()}',
                        style: GoogleFonts.akshar(
                            fontSize: 12,
                            color: Colors.white)),
                      Text(DateFormat('yyyy-MM-dd').format(DateTime.now()),style: TextStyle(
                        fontSize: 10, color: Colors.white
                      ),),
                    ],
                  )
            )),
    ),

    );
  }
}
