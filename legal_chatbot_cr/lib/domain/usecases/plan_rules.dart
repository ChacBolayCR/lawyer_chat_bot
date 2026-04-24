class PlanRules {
  static bool canSend(UserPlan plan, int count) {
    switch (plan) {
      case UserPlan.guest:
        return count < 3;
      case UserPlan.basic:
        return count < 20;
      case UserPlan.premium:
        return true;
    }
  }
}