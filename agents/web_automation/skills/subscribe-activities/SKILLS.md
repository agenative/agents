---
name: subscribe-activities
description: QA skill for testing summer activity subscription workflows on government or municipal web portals. Use this skill when the user asks to test subscribing to summer activities, filtering activities by age/location/schedule, or validating activity registration forms.
---

# Subscribe Activities

A QA skill for verifying that a user can discover, filter, and subscribe to summer activities on a web portal using a participant's demographic profile.

## Test Case Definition

<url>
http://www.gov.ca/summer_activities
</url>

<task>
Search through the available summer activities and subscribe to all activities that match the participant's profile defined in test_data. Filter out any activities that do not fit.
</task>

<test_data>
1. name: Liam Johnson
2. age: 5
3. city: markham
4. province: ontario
5. preference: Saturday and Sunday activities after 10:00am EDT.
</test_data>

<workflow>
1. Navigate to the summer activities section appropriate for the participant's age group.
2. Browse or search for activities — the activity types listed (e.g. swimming, dancing, scientific, gymnasium, group play) are examples only, not an exhaustive list. Use test_data criteria as the true filter.
3. Shortlist activities matching: location in GTA (Markham), age-appropriate for a 5-year-old, scheduled on Saturday or Sunday after 10:00am EDT.
4. For each qualifying activity, complete the subscription form using test_data. Log any form fields that cannot be filled from test_data and continue to the next activity.
5. Verify each subscription with an on-screen confirmation signal (confirmation message, booking reference, or success status).
</workflow>

<success_criteria>
At least one qualifying summer activity is successfully subscribed with an on-screen confirmation.
</success_criteria>

## Execution Rules

- **test_data is the source of truth** for both filtering activities and filling subscription forms. The participant's age, city, province, and schedule preference drive all decisions.
- **Activity types in the workflow are examples only.** Do not exclude activities solely because they are not listed. Apply test_data criteria to all available activities.
- **Subscribe to ALL qualifying activities.** Do not stop after the first success.
- **Missing form fields**: If a required form field cannot be filled from test_data, log the blocked field and continue to the next activity. Do not stop the entire test.
- **Proof of subscription**: A visible on-screen confirmation (message, booking reference, or success status) is required. Reaching the submit button is not sufficient.
- **No matching activities**: Report `Fail` with reason "No activities found matching the criteria."
- **URL unreachable**: Report `Fail` immediately with reason "URL unreachable." No retries.
- **workflow is loose guidance**: If the site offers a more direct path to achieve the task, take it.

## Output

```
test_result: Pass / Partial / Fail
analysis: Summary of what was achieved and why the result is Pass, Partial, or Fail - evaluated against success_criteria. Include any blocked fields or unsubscribed activities.
log: Step-by-step account of all operations performed, including skipped or blocked steps.
```
