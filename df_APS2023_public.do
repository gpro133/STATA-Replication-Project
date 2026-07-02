**#* ~ USE COMMAND ~ *
use "APS_2023.dta" 

**#* VARIABLE GENERATION *
* De-stringing Variables *
encode q20i, generate (SATa)
encode q26e, generate (SATb)
encode q20a, generate (IJCa)
encode q20b, generate (IJCb)
encode q35, generate (IJCc)
encode q21b, generate (IGCa)
encode q38d, generate (IGCb)
encode q37, generate (ISCa)
encode q22f, generate (ISCb)
encode q39a, generate (PC)
encode q5, generate (SSa)
encode q23, generate (SSb)
* - NOTE: Variable q23 is missing from the dataset. - *
encode q1, generate (gender)
encode q2, generate (age)
numlabel _all, add force

**#* VARIABLE LABELS *
label variable SATa "Job Satisfaction: Overall, I am satisfied with my job"
label variable SATb "Job Satisfaction: I would recommend my agency as a good place to work"

label variable IJCa "Individual-Job Compatibility (I-JC): My job gives me opportunities to utilise my skills"
label variable IJCb "Individual-Job Compatibility (I-JC): The work I do gives me a sense of accomplishment"
label variable IJCc "Individual-Job Compatibility (I-JC): I am able to access relevant formal and informal learning and development when and where required."

label variable IGCa "Individual–Group Compatibility (I-GC): The people in my workgroup cooperate to get the job done"
label variable IGCb "Individual–Group Compatibility (I-GC): I receive the respect I deserve from my colleagues at work"

label variable ISCa "Individual–Supervisor Compatibility (I-SC): To what extent do you agree that your recent performance and development discussions with your supervisor helped improve your performance?"
label variable ISCb "Individual–Supervisor Compatibility (I-SC): My supervisor provides me with helpful feedback to improve my performance"

label variable PC "Physical Conditions: I am satisfied with the policies/practices in place to help me manage my health and wellbeing"

label variable SSa "Supervisor Status: What is your current, actual classification level? [This is the classification level you are currently assigned, including temporary assignment and/or acting or higher duties]"

label variable gender "Gender: How do you describe your gender?  [Gender refers to current gender, which may be different to sex recorded at birth and may be different to what is indicated on legal documents]"

label variable age "Age: How old were you at your last birthday?"

**#* VALUE LABELS *
* Job Satisfaction: Overall, I am satisfied with my job (Index 1-5) *
recode SATa (1=.) (6=1) (3=2) (4=3) (2=4) (5=5)
numlabel SATa, add force
lab define SATaLabels 1 "1. Strongly Disagree" 2 "2. Diagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify
lab val SATa SATaLabels
tab SATa

tab q20i
* - Note: I add tabs for the original variables just so I can check my work along the way. - *

* Job Satisfaction: I would recommend my agency as a good place to work *
recode SATb (1=.) (6=1) (3=2) (4=3) (2=4) (5=5) 
numlabel SATb, add force 
lab define SATbLabels 1 "1. Strongly disagree" 2 "2. Disagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify 
lab val SATb SATbLabels
tab SATb 

tab q26e

* Individual-Job Compatibility (I-JC): My job gives me opportunities to utilise my skills (Index 1-5) *
recode IJCa (1=.) (6=1) (3=2) (4=3) (2=4) (5=5)
numlabel IJCa, add force
lab define IJCaLabels 1 "1. Strongly Disagree" 2 "2. Diagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify
lab val IJCa IJCaLabels
tab IJCa

tab q20a

* Individual-Job Compatibility (I-JC): The work I do gives me a sense of accomplishment (Index 1-5) *
recode IJCb (1=.) (6=1) (3=2) (4=3) (2=4) (5=5)
numlabel IJCb, add force
lab define IJCbLabels 1 "1. Strongly Disagree" 2 "2. Diagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify
lab val IJCb IJCbLabels
tab IJCb

tab q20b

* Individual-Job Compatibility (I-JC): I am able to access relevant formal and informal learning and development when and where required (Index 1-5) *
recode IJCc (1=.) (6=1) (3=2) (4=3) (2=4) (5=5)
numlabel IJCc, add force
lab define IJCcLabels 1 "1. Strongly Disagree" 2 "2. Diagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify
lab val IJCc IJCcLabels
tab IJCc

* - NOTE: The inclusion of IJCc resulted in low internal consistency in an index with IJCa and IJCb. This variable was thus dropped. - *

tab q35

* Individual–Group Compatibility (I-GC): The people in my workgroup cooperate to get the job done (Index 1-5) *
recode IGCa (1=.) (6=1) (3=2) (4=3) (2=4) (5=5)
numlabel IGCa, add force
lab define IGCaLabels 1 "1. Strongly Disagree" 2 "2. Diagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify
lab val IGCa IGCaLabels
tab IGCa

tab q21b

* Individual–Group Compatibility (I-GC): I receive the respect I deserve from my colleagues at work (Index 1-5) *
recode IGCb (1=.) (3=1) (5=2) (6=3) (4=4) (2=5)
numlabel IGCb, add force
lab define IGCbLabels 1 "1. Never" 2 "2. Rarely" 3 "3. Sometimes" 4 "4. Often" 5 "5. Always", modify
lab val IGCb IGCbLabels
tab IGCb

* - NOTE: IGCb was also dropped as its inclusion in an index with IGCa resulted in low internal consistency. It was judged that IGCa better represented what was captured in the Wang and Brower (2019). - *

tab q38d

* Individual–Supervisor Compatibility (I-SC): To what extent do you agree that your recent performance and development discussions with your supervisor helped improve your performance? (Index 1-5) *
recode ISCa (1 5=.) (7=1) (3=2) (4=3) (2=4) (6=5)
numlabel ISCa, add force
lab define ISCaLabels 1 "1. Strongly Disagree" 2 "2. Disagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify
lab val ISCa ISCaLabels
tab ISCa

tab q37

* Individual–Supervisor Compatibility (I-SC): My supervisor provides me with helpful feedback to improve my performance (Index 1-5) *
recode ISCb (1=.) (6=1) (3=2) (4=3) (2=4) (5=5)
numlabel ISCb, add force
lab define ISCbLabels 1 "1. Strongly Disagree" 2 "2. Diagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify
lab val ISCb ISCbLabels
tab ISCb

tab q22f

* Physical Conditions: I am satisfied with the policies/practices in place to help me manage my health and wellbeing (Index 1-5) *
recode PC (1=.) (6=1) (3=2) (4=3) (2=4) (5=5)
numlabel PC, add force
lab define PCLabels 1 "1. Strongly Disagree" 2 "2. Disagree" 3 "3. Neither agree nor disagree" 4 "4. Agree" 5 "5. Strongly Agree", modify
lab val PC PCLabels
tab PC

tab q39a

* Supervisor Status: What is your current, actual classification level? [This is the classification level you are currently assigned, including temporary assignment and/or acting or higher duties] (Binary) *
recode SSa (1=.) (4=1) (2=2) (3=3)
numlabel SSa, add force
lab define SSaLabels 1 "1. Trainee/Graduate/Cadet/APS" 2 "2. Executive level (EL)" 3 "3. Senior Executive Service Band (SES)", modify
lab val SSa SSaLabels
tab SSa

generate BSSa = SSa
tab BSSa
recode BSSa (2 3=1)(1=0)
label variable BSSa "Binary Supervisor Status"
lab define BSSaLabels 0 "0. No (Non-Supervisor Status)" 1 "1. Yes (Supervisor Status)", modify
lab val BSSa BSSaLabels
tab BSSa

tab q5

* Gender: How do you describe your gender?  [Gender refers to current gender, which may be different to sex recorded at birth and may be different to what is indicated on legal documents] (Binary, male = 1) *
recode gender (2=1) (5=2) (3=3) (1=4) (4=5)
numlabel gender, add force
lab define genderLabels 1 "1. Man or male" 2 "2. Woman or female" 3 "3. Non-binary" 4 "4. I use a different term" 5 "5. Prefer not to say", modify
lab val gender genderLabels
tab gender

generate BGender = gender
tab BGender
recode BGender (1=1)(2=0)(3=.)(4=.)(5=.)
label variable BGender "Binary Gender"
lab define BGenderLabels 0 "0. Woman or female" 1 "1. Man or male", modify
lab val BGender BGenderLabels

tab q1

* Age: How old were you at your last birthday? (Interval) *
recode age (1 4 =.) (5=1) (2=2) (3=3)
numlabel age, add force
lab define ageLabels 1 "1. Under 40 years" 2 "2. 40-54 years" 3 "3. 55 years or older", modify
lab val age ageLabels
tab age

tab q2

**#* INDEXES *
* Job Satisfaction Index*
generate IndexSAT = (SATa + SATb)/2
label variable IndexSAT "Job Satisfaction Index"
tab IndexSAT

alpha SATa SATb

* Individual-Job Compatibility Index *
generate IndexIJC = (IJCa + IJCb)/2
label variable IndexIJC "Individual-Job Compatibility Index"
tab IndexIJC

alpha IJCa IJCb

* Individual–Supervisor Compatibility Index *
generate IndexISC = (ISCa + ISCb)/2
label variable IndexISC "Individual–Supervisor Compatibility Index"
tab IndexISC

alpha ISCa ISCb

* Original Descriptive Statistics *
summarize IndexSAT
summarize IndexIJC
summarize IGCa
summarize IndexISC
summarize PC
summarize BSSa
summarize BGender
summarize age

**#* WANG AND BROWER REPLICATION MODELS *
* Model 1 *
reg IndexJobSat PC BSSa BGender age if IndexIJC!=. & IndexISC!=. & IGCa!=., robust

* Model 2 *
reg IndexJobSat PC BSSa BGender age IndexIJC IGCa IndexISC, robust

* Investigation *
alpha IndexJobSat PC

reg IndexJobSat i.age PC BSSa BGender if IndexIJC!=. & IndexISC!=. & IGCa!=., robust
reg IndexJobSat ib2.age PC BSSa BGender if IndexIJC!=. & IndexISC!=. & IGCa!=., robust
reg IndexJobSat i.age BGender IndexISC PC supervisor IndexIJC IGCa, robust
reg IndexJobSat ib2.age BGender IndexISC PC supervisor IndexIJC IGCa, robust

reg IndexJobSat i.BGender PC BSSa age if IndexIJC!=. & IndexISC!=. & IGCa!=., robust
reg IndexJobSat ib1.BGender PC BSSa age if IndexIJC!=. & IndexISC!=. & IGCa!=., robust
reg IndexJobSat i.BGender PC BSSa age IndexIJC IGCa IndexISC, robust
reg IndexJobSat ib1.BGender PC BSSa age IndexIJC IGCa IndexISC, robust

reg IndexJobSat i.BSSa PC BGender age if IndexIJC!=. & IndexISC!=. & IGCa!=., robust
reg IndexJobSat i.BSSa PC BGender age IndexIJC IGCa IndexISC, robust
reg IndexJobSat ib1.BSSa PC BGender age IndexIJC IGCa IndexISC, robust

**#* UPDATED DESCRIPTIVE STATISTICS *
sum IndexJobSat age BGender PC BSSa IndexIJC IndexISC IGCa if PC!=. & age!=. & BGender!=. & BSSa!=. & IndexJobSat!=. & IndexIJC!=. & IndexISC!=. & IGCa!=.

