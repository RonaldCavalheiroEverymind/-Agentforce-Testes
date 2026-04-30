trigger LeadQualificationValidation on Lead (before insert, before update) {
    LeadQualificationValidator.validate(Trigger.new);
}
