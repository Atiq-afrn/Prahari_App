import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_text_field.dart';

class BankDetailsScreen extends StatefulWidget {
  const BankDetailsScreen({super.key});

  @override
  State<BankDetailsScreen> createState() => _BankDetailsScreenState();
}

class _BankDetailsScreenState extends State<BankDetailsScreen> {
  /// CONTROLLERS
  final TextEditingController bankNameController =
  TextEditingController();

  final TextEditingController accountHolderController =
  TextEditingController();

  final TextEditingController accountNumberController =
  TextEditingController();

  final TextEditingController ifscController =
  TextEditingController();

  /// SAMPLE DATA (API FRIENDLY)
  List<Map<String, dynamic>> bankList = [
    {
      "bankName": "State Bank of India",
      "holderName": "Ramesh Kumar",
      "accountNumber": "XXXXXX4589",
      "ifsc": "SBIN0004589",
    }
  ];

  /// =========================
  /// ADD / EDIT BANK DIALOG
  /// =========================
  void showBankDialog({Map<String, dynamic>? bank, int? index}) {
    /// EDIT MODE
    if (bank != null) {
      bankNameController.text = bank["bankName"];
      accountHolderController.text = bank["holderName"];
      accountNumberController.text = bank["accountNumber"];
      ifscController.text = bank["ifsc"];
    } else {
      /// ADD MODE
      bankNameController.clear();
      accountHolderController.clear();
      accountNumberController.clear();
      ifscController.clear();
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          titlePadding:
          const EdgeInsets.fromLTRB(24, 22, 24, 10),
          contentPadding:
          const EdgeInsets.fromLTRB(24, 10, 24, 20),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.account_balance,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                bank == null
                    ? "Add Bank Details"
                    : "Edit Bank Details",
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ],
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomTextField(
                  hintText: "Bank Name",
                  controller: bankNameController,
                  prefixIcon:
                  const Icon(Icons.account_balance),
                ),

                const SizedBox(height: 14),

                CustomTextField(
                  hintText: "Account Holder Name",
                  controller: accountHolderController,
                  prefixIcon:
                  const Icon(Icons.person_outline),
                ),

                const SizedBox(height: 14),

                CustomTextField(
                  hintText: "Account Number",
                  controller: accountNumberController,
                  keyboardType: TextInputType.number,
                  maxLength: 18,
                  prefixIcon:
                  const Icon(Icons.credit_card),
                ),

                const SizedBox(height: 14),

                CustomTextField(
                  hintText: "IFSC Code",
                  controller: ifscController,
                  prefixIcon:
                  const Icon(Icons.qr_code_2_outlined),
                ),
              ],
            ),
          ),

          actionsPadding:
          const EdgeInsets.fromLTRB(20, 0, 20, 20),

          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize:
                      const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Cancel"),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: AppColors.primary,
                      minimumSize:
                      const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(14),
                      ),
                    ),

                    onPressed: () {
                      final bankData = {
                        "bankName":
                        bankNameController.text,
                        "holderName":
                        accountHolderController.text,
                        "accountNumber":
                        accountNumberController.text,
                        "ifsc": ifscController.text,
                      };

                      setState(() {
                        /// EDIT
                        if (index != null) {
                          bankList[index] = bankData;
                        }

                        /// ADD
                        else {
                          bankList.add(bankData);
                        }
                      });

                      Navigator.pop(context);
                    },

                    child: Text(
                      bank == null ? "Save" : "Update",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    bankNameController.dispose();
    accountHolderController.dispose();
    accountNumberController.dispose();
    ifscController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        elevation: 0,
        title: const Text("Bank Details"),
      ),

      /// ADD BANK BUTTON
      floatingActionButton: FloatingActionButton.extended(
        elevation: 0,
        backgroundColor: AppColors.primary,
        onPressed: () => showBankDialog(),
        icon: const Icon(
          Icons.add,
          color: Colors.white,
        ),
        label: const Text(
          "Add Bank",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: bankList.isEmpty
          ? const Center(
        child: Text("No bank details added"),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: bankList.length,
        itemBuilder: (context, index) {
          final bank = bankList[index];

          return Container(
            margin:
            const EdgeInsets.only(bottom: 16),

            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(28),

              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1E3C72),
                  Color(0xFF2A5298),
                ],
              ),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  /// TOP ROW
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding:
                            const EdgeInsets
                                .all(12),
                            decoration:
                            BoxDecoration(
                              color: Colors.white
                                  .withOpacity(.15),
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  16),
                            ),
                            child: const Icon(
                              Icons.account_balance,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(width: 14),

                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Text(
                                bank["bankName"],
                                style:
                                const TextStyle(
                                  color:
                                  Colors.white,
                                  fontSize: 17,
                                  fontWeight:
                                  FontWeight
                                      .w700,
                                ),
                              ),

                              const SizedBox(
                                  height: 4),

                              const Text(
                                "Primary Bank Account",
                                style:
                                TextStyle(
                                  color: Colors
                                      .white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      PopupMenuButton(
                        iconColor: Colors.white,
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            child:
                            const Text("Edit"),
                            onTap: () {
                              Future.delayed(
                                Duration.zero,
                                    () {
                                  showBankDialog(
                                    bank: bank,
                                    index: index,
                                  );
                                },
                              );
                            },
                          ),

                          PopupMenuItem(
                            child:
                            const Text("Delete"),
                            onTap: () {
                              Future.delayed(
                                Duration.zero,
                                    () {
                                  setState(() {
                                    bankList
                                        .removeAt(
                                        index);
                                  });
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// ACCOUNT NUMBER
                  Text(
                    bank["accountNumber"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 28),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,
                    children: [
                      /// HOLDER
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              "Account Holder",
                              style: TextStyle(
                                color:
                                Colors.white70,
                                fontSize: 11,
                              ),
                            ),

                            const SizedBox(
                                height: 6),

                            Text(
                              bank["holderName"],
                              style:
                              const TextStyle(
                                color:
                                Colors.white,
                                fontWeight:
                                FontWeight
                                    .w600,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// IFSC
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.end,
                        children: [
                          const Text(
                            "IFSC",
                            style: TextStyle(
                              color:
                              Colors.white70,
                              fontSize: 11,
                            ),
                          ),

                          const SizedBox(
                              height: 6),

                          Text(
                            bank["ifsc"],
                            style:
                            const TextStyle(
                              color: Colors.white,
                              fontWeight:
                              FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}