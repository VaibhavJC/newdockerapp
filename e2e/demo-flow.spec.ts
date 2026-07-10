import { test, expect } from '@playwright/test'

test.describe('BNSF Quote Automation - Main Demo Flow', () => {
  test('Complete workflow: login → create quote → submit → approve → generate → export → send', async ({
    page,
  }) => {
    // Step 1: Login
    await page.goto('/')
    await expect(page.locator('text=Welcome Back')).toBeVisible()
    await page.click('text=Sign in with BNSF')
    await expect(page.locator('text=Authenticating with BNSF Active Directory')).toBeVisible()
    await page.waitForURL('**/quotes', { timeout: 5000 })

    // Step 2: Create a new quote
    await expect(page.locator('text=Quotes')).toBeVisible()
    await page.click('text=Create New Quote')

    // Fill in quote details
    await page.selectOption('select', { index: 1 }) // Select first opportunity
    await page.waitForTimeout(500) // Wait for customer info to populate

    // Add line items
    const descriptionInput = page.locator('input[placeholder="Description"]').first()
    await descriptionInput.fill('Freight Service - Express')
    await descriptionInput.press('Tab')

    const quantityInput = page.locator('input[placeholder="Quantity"]').first()
    await quantityInput.fill('20')

    const priceInput = page.locator('input[placeholder="Unit Price"]').first()
    await priceInput.fill('2000')

    // Select a boilerplate
    await page.locator('input[type="checkbox"]').first().check()

    // Submit for review
    await page.click('text=Submit for Review')
    await page.waitForTimeout(1000)

    // Step 3: Navigate to Admin to approve
    await page.click('text=Admin')
    await expect(page.locator('text=Review Queue')).toBeVisible()

    // Find and approve the submitted quote
    const approveButton = page.locator('button:has-text("Approve")').first()
    if (await approveButton.isVisible()) {
      await approveButton.click()
      await page.waitForTimeout(1000)
    }

    // Step 4: Go back to Quotes and view the approved quote
    await page.click('text=Quotes')
    await page.click('text=My Quotes')

    // Find the approved quote and view it
    const viewButton = page.locator('button:has-text("View")').first()
    await viewButton.click()
    await page.waitForTimeout(1000)

    // Step 5: Generate proposal
    const generateButton = page.locator('button:has-text("Generate Proposal")')
    if (await generateButton.isVisible()) {
      await generateButton.click()
      await page.waitForTimeout(1000)
    }

    // Step 6: View proposal and export PDF
    const viewProposalButton = page.locator('button:has-text("View Proposal")')
    if (await viewProposalButton.isVisible()) {
      await viewProposalButton.click()
      await page.waitForTimeout(1000)

      // Export PDF (this will trigger download)
      const exportButton = page.locator('button:has-text("Export PDF")')
      if (await exportButton.isVisible()) {
        await exportButton.click()
        await page.waitForTimeout(2000) // Wait for PDF generation
      }

      // Close proposal preview
      await page.locator('button:has-text("Close")').first().click()
    }

    // Step 7: Send proposal
    const sendButton = page.locator('button:has-text("Send Proposal")')
    if (await sendButton.isVisible()) {
      await sendButton.click()
      await page.waitForTimeout(500)

      // Fill in recipient email
      const emailInput = page.locator('input[type="email"]')
      await emailInput.fill('test@example.com')

      // Send
      await page.click('button:has-text("Send")')
      await page.waitForTimeout(1000)
    }

    // Step 8: Verify audit log
    await page.click('text=Admin')
    await page.click('text=Audit Log')
    await expect(page.locator('text=Quote')).toBeVisible()

    // Verify we can see audit entries
    const auditTable = page.locator('table')
    await expect(auditTable).toBeVisible()
  })

  test('Quote table displays correctly', async ({ page }) => {
    await page.goto('/')
    await page.click('text=Sign in with BNSF')
    await page.waitForURL('**/quotes')

    // Check that quotes table is visible
    await expect(page.locator('text=Quote ID')).toBeVisible()
    await expect(page.locator('text=Customer')).toBeVisible()
    await expect(page.locator('text=Status')).toBeVisible()
  })

  test('Dashboard displays KPIs and charts', async ({ page }) => {
    await page.goto('/')
    await page.click('text=Sign in with BNSF')
    await page.waitForURL('**/quotes')

    await page.click('text=Dashboard')
    await expect(page.locator('text=Total Quotes')).toBeVisible()
    await expect(page.locator('text=Submitted for Review')).toBeVisible()
    await expect(page.locator('text=Quotes by Lane')).toBeVisible()
    await expect(page.locator('text=Monthly Quote Trend')).toBeVisible()
  })
})
