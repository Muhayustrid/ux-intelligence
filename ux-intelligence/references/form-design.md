# Forms and error prevention

Start with the decision the submitted data enables. Remove a field only after checking its downstream use. Reuse data already entered in the same process when appropriate, and show enough context for the user to correct a wrong default. [WAI forms tutorial](https://www.w3.org/WAI/tutorials/forms/)

- Give each field a persistent, programmatically associated label. Place required status, units, constraints, and a format example where they are needed. Associate instructions with the input. Use a fieldset and legend for related radio buttons when appropriate.
- Match controls to data. Keep identifiers with leading zeros as text. Configure an appropriate mobile input mode and autocomplete purpose where applicable. Accept valid pasted input and localized amounts in supported formats.
- Order fields by the user’s task. Reveal conditional fields near the triggering choice. When a field becomes hidden, verify whether its old value is still valid for submission.
- Validate when a person has had a fair chance to complete a value. Keep server validation authoritative. After a failed submission, preserve valid input and show a specific correction near each invalid field. A linked error summary is useful for multiple or off-screen errors. Bring the summary or first invalid field into focus where appropriate. [WAI user notifications](https://www.w3.org/WAI/tutorials/forms/notifications/)
- Before a consequential submission, expose the amount, recipient, or affected records at a point where correction is possible. For applicable financial, legal, or stored-data submissions, check which permitted safeguard the flow provides: reversibility, checking with correction, or review with confirmation and correction. [WCAG 3.3.4](https://www.w3.org/WAI/WCAG22/Understanding/error-prevention-legal-financial-data.html)

**Exercise one realistic failure.** Submit two invalid values and one valid value using the keyboard. Follow the error messages, correct the two fields, and submit again. Check that the valid value survives, focus stays useful, and success is tied to a confirmed result. If the form cannot be run, describe those steps as pending verification.
