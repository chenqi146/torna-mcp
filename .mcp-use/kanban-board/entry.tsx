import React from 'react'
import { createRoot } from 'react-dom/client'
import './styles.css'
import Component from '/Users/cqmike/cqProject/torna-mcp/resources/kanban-board.tsx'

const container = document.getElementById('widget-root')
if (container && Component) {
  const root = createRoot(container)
  root.render(<Component />)
}
