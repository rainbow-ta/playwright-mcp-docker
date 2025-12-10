import { test, expect } from '@playwright/test';

test('トップページのタイトルを確認する', async ({ page }) => {
  // Arrange: テスト対象のURLを指定して事前条件を整える
  const targetUrl = 'https://example.com/';

  // Act: ページへアクセスして実際の挙動を引き起こす
  await page.goto(targetUrl);

  // Assert: 期待するタイトルやテキストが表示されていることを検証する
  await expect(page).toHaveTitle(/Example Domain/);
  await expect(page.getByRole('heading', { name: 'Example Domain' })).toBeVisible();
});
