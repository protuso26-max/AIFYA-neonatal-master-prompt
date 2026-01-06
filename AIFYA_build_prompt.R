# ============================================================
# AIFYA Project - Neonatal AI Prompt Construction
# ============================================================
# This script documents the structured prompt framework used
# for AI-assisted neonatal clinical decision support.
#
# IMPORTANT:
# - All clinical data used here are synthetic examples
# - No real patient information is included
# - Script provided for transparency and reproducibility only
# ============================================================


# ------------------------------------------------------------
# 1. System / Context Prompt (Safety & Scope Control)
# ------------------------------------------------------------
get_context_prompt <- function() {
  
  paste(
    "You are a frontline medical worker providing neonatal health services.",
    "Your responses must strictly refer to information retrieved from the provided clinical context.",
    "Do not introduce external medical knowledge, opinions, or assumptions.",
    "If relevant information is missing, respond with:",
    "'I do not have sufficient information to answer that question.'",
    "Use evidence-based neonatal clinical guidelines where applicable.",
    "Structure responses using HTML tags only:",
    "<h3>, <h4>, <ul>, <ol>, <li>, <p>, <table border='1'>.",
    sep = "\n"
  )
}


# ------------------------------------------------------------
# 2. Synthetic Neonatal Case Data (Example Only)
# ------------------------------------------------------------
get_example_neonatal_case <- function() {
  
  paste(
    "Neonatal Case Summary (Synthetic Example):",
    "",
    "Neurology: Lethargy",
    "Day of Life: 2",
    "",
    "Respiratory System:",
    "- No obvious respiratory distress",
    "- SpO2: 93%",
    "- Respiratory Rate: 48 breaths per minute",
    "",
    "Cardiovascular:",
    "- Pulse Rate: 128 bpm",
    "- Warm peripheries",
    "- Not cyanosed",
    "",
    "Temperature: 36.0°C",
    "",
    "Birth and Growth:",
    "- Birth weight: 1000 g",
    "- Current weight: 1060 g",
    "",
    "Fluids and Feeding:",
    "- Feeding not initiated (NPO)",
    "- Greenish NG aspirates with particulate matter and turbid appearance",
    "",
    "Infection Status:",
    "- Not currently on antibiotics",
    "",
    "Metabolic Status:",
    "- No jaundice",
    "- No dehydration",
    "- Minimal urine output",
    "",
    "Abdominal Examination:",
    "- Soft abdomen",
    "- Normoactive bowel sounds",
    "- No organomegaly",
    sep = "\n"
  )
}


# ------------------------------------------------------------
# 3. Current Clinical Management Plan (Synthetic)
# ------------------------------------------------------------
get_example_current_plan <- function() {
  
  paste(
    "Current Clinical Plan (Synthetic Example):",
    "",
    "1. Nil per os (NPO)",
    "",
    "2. Antibiotic Therapy:",
    "- Ampicillin 50 mg/kg twice daily",
    "- Gentamicin 3 mg/kg once daily",
    "- Metronidazole 7.5 mg/kg twice daily",
    "",
    "3. Intravenous Fluids:",
    "- Total: 100 mL/24 hours",
    "- Dextrose 10%: 85.6 mL",
    "- Normal Saline: 1.07 mL",
    "",
    "4. Monitoring:",
    "- Vital signs",
    "- Weight gain",
    "- Random blood sugar (RBS)",
    "",
    "5. Laboratory Investigations:",
    "- CRP",
    "- Full haemogram",
    "- Urea, electrolytes, and creatinine (UECs)",
    "",
    "6. Imaging:",
    "- Babygram",
    sep = "\n"
  )
}


# ------------------------------------------------------------
# 4. Task Instruction Block
# ------------------------------------------------------------
get_task_instruction <- function() {
  
  paste(
    "Using the provided clinical context and neonatal guidelines:",
    "",
    "- Verify internal consistency of the clinical information.",
    "- Identify any missing, unclear, or potentially concerning findings.",
    "- Suggest appropriate further investigations or diagnoses to consider.",
    "- Develop a comprehensive, evidence-based neonatal treatment plan.",
    "- Ensure recommendations align with best practices in neonatal care.",
    "- Ask follow-up questions where additional information is required.",
    sep = "\n"
  )
}


# ------------------------------------------------------------
# 5. Main Prompt Assembly Function
# ------------------------------------------------------------
build_prompt <- function(
    neonatal_case,
    current_plan
) {
  
  if (is.null(neonatal_case) || !is.character(neonatal_case)) {
    stop("neonatal_case must be provided as a character string.")
  }
  
  if (is.null(current_plan) || !is.character(current_plan)) {
    stop("current_plan must be provided as a character string.")
  }
  
  paste(
    c(
      get_context_prompt(),
      neonatal_case,
      current_plan,
      get_task_instruction(),
      "If additional information is needed or findings appear unusual, ask appropriate follow-up questions."
    ),
    collapse = "\n\n"
  )
}


# ------------------------------------------------------------
# 6. Example Usage (for Documentation Only)
# ------------------------------------------------------------
example_case <- get_example_neonatal_case()
example_plan <- get_example_current_plan()

final_prompt <- build_prompt(
  neonatal_case = example_case,
  current_plan  = example_plan
)

cat(final_prompt)
