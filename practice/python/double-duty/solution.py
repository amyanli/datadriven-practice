import collections
def allocate_budget(projects: list[dict], assignments: list[dict]) -> dict[str, float]:
  res = collections.defaultdict(float)
  
  budget = {}
  for p in projects:
    budget[p["project_id"]] = p["budget"]
 
    # project_id -> list of employees
  project_employees = collections.defaultdict(list)
  
  for row in assignments: 
    project_id = row['project_id']
    employee_id = row['employee_id']
    
    project_employees[project_id].append(employee_id)
    
  for project_id, employees in project_employees.items():
    if project_id not in budget:
      continue
    
    budgets = budget[project_id]
    
    share = budgets/len(employees)
    
    for employee in employees:
      res[employee] += share 
  
  return dict(res)
