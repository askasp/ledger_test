# Task Planner UX Exploration - Progress

## What We've Built

### Core Structure
- **Flat task structure** - All tasks at same level, organized by **tags** (no projects, no nesting)
- **Tags format**: `#tagname` (e.g., `#work`, `#infra`, `#phoenix`, `#personal`)
- **3-state workflow**: Backlog → In Progress → Done

### UI Components

**Left Panel (Task List)**
- Header shows "Today" with task counts (open/done)
- Tabs: Today, Week, Backlog, Done
- Each task shows: Title, tags, priority (dot), due date, status checkbox

**Right Panel (Task Detail)**
- Task title and ID
- Due date with overdue highlighting
- Priority indicator (colored dot)
- Tags display as badges
- Status display (Backlog/In Progress/Done with colored dot)
- **Rich text notes area** with Obsidian-style interface

**Obsidian-Style Editor**
- Minimal, distraction-free
- Auto-hiding toolbar (appears when text is selected)
- Supports: Checklists, Bold/Italic/Underline, Links, Code blocks, Headings
- Clean typography and spacing

### Design Principles
- Minimal interface inspired by Obsidian
- Flat task structure with tag-based organization
- Rich text editing with minimal UI interference
- Simple 3-state workflow
- Auto-hiding editor toolbar

## How to View

The app is running on port 5000. Navigate to `http://localhost:5000` to see the task planner.

## Next Steps for Iteration

Based on what you see, we can iterate on:
- Editor toolbar implementation (Obsidian-style auto-hide)
- Tag management UI
- Task creation flow
- Status transitions
- Checklist support in editor
- Formatting toolbar options
