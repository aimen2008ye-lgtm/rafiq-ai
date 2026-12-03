# -*- coding: utf-8 -*-
import sys

with open('artifacts/rafiq-ai/src/App.tsx', 'r', encoding='utf-8') as f:
    code = f.read()

import_marker = """import {
  GRADE_SUBJECTS_MAP,
  SUBJECT_UNITS_CATALOG,
  getUnitsForSelection,
  type UnitItem,
} from "./curriculum-catalog";
"""

catalog_start = code.find("const SUBJECT_UNITS_CATALOG:")
catalog_end = code.find("const StudentJourneyContext = createContext<StudentJourneyState | null>(null);")

if catalog_start != -1 and catalog_end != -1:
    code = code[:catalog_start] + import_marker + "\n" + code[catalog_end:]
    print("Catalog imported successfully.")

# Replace shouldLoadLessons and currentUnits
old_load = """  const shouldLoadLessons =
    grade === '9' &&
    (selectedSubject === 'mathematics' || selectedSubject === 'science') &&
    selectedPart !== null &&
    selectedUnitId !== null;

  const currentUnits =
    selectedSubject && selectedPart
      ? SUBJECT_UNITS_CATALOG[selectedSubject]?.[selectedPart]
      : null;"""

new_load = """  const shouldLoadLessons =
    Boolean(grade) &&
    Boolean(selectedSubject) &&
    selectedPart !== null &&
    selectedUnitId !== null;

  const currentUnits =
    selectedSubject && selectedPart
      ? getUnitsForSelection(grade, selectedSubject, selectedPart)
      : null;"""

if old_load in code:
    code = code.replace(old_load, new_load)
    print("shouldLoadLessons and currentUnits updated.")

# Replace the subject buttons and part options in JSX
old_jsx_block = """                  {grade === '9' ? (
                    <>
                      <div className="flex flex-col sm:flex-row gap-2">
                        <button
                          type="button"
                          className={`subject-option ${selectedSubject === 'mathematics' ? 'is-selected' : ''}`}
                          aria-pressed={selectedSubject === 'mathematics'}
                          onClick={() => {
                            setSelectedSubject((current) => current === 'mathematics' ? null : 'mathematics');
                            setSelectedPart(null);
                            setSelectedUnitId(null);
                            setUnitSelected(false);
                            setSelectedLesson(null);
                            setSelectedLessonId(null);
                          }}
                          data-testid="button-subject-mathematics"
                        >
                          <span className="subject-option-main">
                            <span className="subject-option-icon" aria-hidden="true"><Calculator /></span>
                            <span className="subject-option-name">الرياضيات</span>
                          </span>
                          <span className="subject-option-indicator" aria-hidden="true">
                            {selectedSubject === 'mathematics' && <Check />}
                          </span>
                        </button>

                        <button
                          type="button"
                          className={`subject-option ${selectedSubject === 'science' ? 'is-selected' : ''}`}
                          aria-pressed={selectedSubject === 'science'}
                          onClick={() => {
                            setSelectedSubject((current) => current === 'science' ? null : 'science');
                            setSelectedPart(null);
                            setSelectedUnitId(null);
                            setUnitSelected(false);
                            setSelectedLesson(null);
                            setSelectedLessonId(null);
                          }}
                          data-testid="button-subject-science"
                        >
                          <span className="subject-option-main">
                            <span className="subject-option-icon" aria-hidden="true"><FlaskConical /></span>
                            <span className="subject-option-name">العلوم</span>
                          </span>
                          <span className="subject-option-indicator" aria-hidden="true">
                            {selectedSubject === 'science' && <Check />}
                          </span>
                        </button>
                      </div>

                      <p className="subject-picker-hint" aria-live="polite" data-testid="text-subject-selection">
                        {selectedSubject === 'mathematics'
                          ? 'تم اختيار الرياضيات. اختر الجزء للمتابعة.'
                          : selectedSubject === 'science'
                          ? 'تم اختيار العلوم. اختر الجزء للمتابعة.'
                          : 'اختر المادة للمتابعة.'}
                      </p>

                      {selectedSubject && (
                        <div className="part-picker" data-testid="part-picker">
                          <h5 className="part-picker-title">الجزء</h5>
                          <div className="part-options">
                            {([
                              { value: 'part-1', label: 'الجزء الأول' },
                              { value: 'part-2', label: 'الجزء الثاني' },
                            ] as const).map((part) => ("""

new_jsx_block = """                  {GRADE_SUBJECTS_MAP[grade] ? (
                    <>
                      <div className="flex flex-wrap gap-2">
                        {GRADE_SUBJECTS_MAP[grade].map((subj) => (
                          <button
                            key={subj.code}
                            type="button"
                            className={`subject-option ${selectedSubject === subj.code ? 'is-selected' : ''}`}
                            aria-pressed={selectedSubject === subj.code}
                            onClick={() => {
                              const nextCode = selectedSubject === subj.code ? null : subj.code;
                              setSelectedSubject(nextCode);
                              if (nextCode && !subj.hasTwoParts) {
                                setSelectedPart('part-1');
                              } else {
                                setSelectedPart(null);
                              }
                              setSelectedUnitId(null);
                              setUnitSelected(false);
                              setSelectedLesson(null);
                              setSelectedLessonId(null);
                            }}
                            data-testid={
                              subj.code === 'mathematics'
                                ? 'button-subject-mathematics'
                                : subj.code === 'science'
                                ? 'button-subject-science'
                                : `button-subject-${subj.code}`
                            }
                          >
                            <span className="subject-option-main">
                              <span className="subject-option-icon" aria-hidden="true">
                                {subj.code === 'mathematics' ? (
                                  <Calculator />
                                ) : subj.code === 'science' ? (
                                  <FlaskConical />
                                ) : (
                                  <BookOpen />
                                )}
                              </span>
                              <span className="subject-option-name">
                                {subj.name}
                                {subj.badge && (
                                  <span className="mr-1.5 px-1.5 py-0.5 text-xs bg-amber-500/20 text-amber-600 rounded">
                                    {subj.badge}
                                  </span>
                                )}
                              </span>
                            </span>
                            <span className="subject-option-indicator" aria-hidden="true">
                              {selectedSubject === subj.code && <Check />}
                            </span>
                          </button>
                        ))}
                      </div>

                      <p className="subject-picker-hint" aria-live="polite" data-testid="text-subject-selection">
                        {selectedSubject === 'mathematics'
                          ? 'تم اختيار الرياضيات. اختر الجزء للمتابعة.'
                          : selectedSubject === 'science'
                          ? 'تم اختيار العلوم. اختر الجزء للمتابعة.'
                          : selectedSubject
                          ? `تم اختيار ${GRADE_SUBJECTS_MAP[grade]?.find((s) => s.code === selectedSubject)?.name || 'المادة'}.`
                          : 'اختر المادة للمتابعة.'}
                      </p>

                      {selectedSubject && (
                        <div className="part-picker" data-testid="part-picker">
                          <h5 className="part-picker-title">الجزء</h5>
                          <div className="part-options">
                            {([
                              { value: 'part-1', label: 'الجزء الأول' },
                              ...(GRADE_SUBJECTS_MAP[grade]?.find((s) => s.code === selectedSubject)?.hasTwoParts !== false
                                ? [{ value: 'part-2', label: 'الجزء الثاني' }]
                                : []),
                            ] as const).map((part) => ("""

if old_jsx_block in code:
    code = code.replace(old_jsx_block, new_jsx_block)
    print("JSX subject picker updated.")
else:
    print("Warning: old_jsx_block did not match exactly, searching closest...")

with open('artifacts/rafiq-ai/src/App.tsx', 'w', encoding='utf-8') as f:
    f.write(code)

print("App.tsx file written successfully.")
