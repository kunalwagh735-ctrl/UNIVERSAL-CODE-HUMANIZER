# Multi-Language Before & After Humanization Examples

Concrete demonstrations of the 7-Layer Deep Structural Naturalization Pipeline preserving 100% identical runtime behavior while stripping synthetic patterns.

---

## 1. TypeScript — Invoice Reconciliation

### Before (Synthetic AI Patterns: Banners, Narrating Comments, Generic Names, Silent Catch, Redundant Temp)
```ts
// ==================== INVOICE HELPER ====================
/**
 * Process the list of invoice data items and calculate the total amount.
 * @param dataList The list of invoice data items
 * @returns The total processed amount
 */
export function processData(dataList: Array<{ amount: number; status: string }>): number {
  // Step 1: Initialize the total variable
  let totalResultValue = 0;

  // Step 2: Check if the list is valid
  if (!dataList || dataList.length === 0) {
    return 0;
  }

  // Step 3: Iterate through each item in the list
  for (const currentItemObj of dataList) {
    try {
      // Check if the item is paid
      if (currentItemObj && currentItemObj.status === "paid") {
        // Add the amount to the total
        totalResultValue = totalResultValue + currentItemObj.amount;
      } else {
        continue;
      }
    } catch (error) {
      // Gracefully handle any unexpected error
      console.log("🚀 Debug error:", error);
    }
  }

  // Return the final calculated result
  const finalOutput = totalResultValue;
  return finalOutput;
}
```

### After (Humanized with `@api=strict` preserving `processData` export name, or renamed when `@api=flexible`)
```ts
export function processData(
  invoices: Array<{ amount: number; status: string }>
): number {
  let total = 0;
  for (const invoice of invoices) {
    if (invoice.status === "paid") {
      total += invoice.amount;
    }
  }
  return total;
}
```

---

## 2. Python — Config Loader

### Before (Java-in-Python Class Wrapper, Bare Except, Narrating Comments)
```python
import json
import os

class ConfigDataManagerHelper:
    """A helper class to seamlessly manage configuration loading."""

    def __init__(self, file_path_str):
        # Store the file path
        self.file_path_str = file_path_str

    def get_config_data(self):
        # Step 1: Check if file exists
        if os.path.exists(self.file_path_str):
            try:
                # Open the file and read JSON
                with open(self.file_path_str, "r", encoding="utf-8") as file_obj:
                    parsed_data_obj = json.load(file_obj)
                    return parsed_data_obj
            except Exception as e:
                print(f"⚠️ Error loading config: {e}")
                return {}
        else:
            return {}
```

### After (Idiomatic Python 3.10+ with `pathlib` & Explicit Error Handling)
```python
import json
from pathlib import Path


def load_config(path: str | Path) -> dict:
    # For Python 3.8–3.9, replace `str | Path` with `Union[str, Path]` from `typing`.
    config_path = Path(path)
    if not config_path.exists():
        return {}
    return json.loads(config_path.read_text(encoding="utf-8"))
```

---

## 3. Go — HTTP Resource Fetcher

### Before (Nested `if err == nil`, Verbose Receiver, Redundant Comments)
```go
package client

import (
	"io"
	"net/http"
)

type HTTPClientManager struct {
	client *http.Client
}

// FetchDataFromEndpoint fetches data from a given URL string
func (thisClientManager *HTTPClientManager) FetchDataFromEndpoint(urlString string) ([]byte, error) {
	// Create HTTP GET request
	responseObj, err := thisClientManager.client.Get(urlString)
	if err == nil {
		defer responseObj.Body.Close()
		// Read the response body
		bodyBytesData, readErr := io.ReadAll(responseObj.Body)
		if readErr == nil {
			return bodyBytesData, nil
		} else {
			return nil, readErr
		}
	} else {
		return nil, err
	}
}
```

### After (Idiomatic Flat Go)
```go
package client

import (
	"fmt"
	"io"
	"net/http"
)

type Client struct {
	http *http.Client
}

func (c *Client) Fetch(url string) ([]byte, error) {
	resp, err := c.http.Get(url)
	if err != nil {
		return nil, fmt.Errorf("get %s: %w", url, err)
	}
	defer resp.Body.Close()

	body, err := io.ReadAll(resp.Body)
	if err != nil {
		return nil, fmt.Errorf("read response %s: %w", url, err)
	}
	return body, nil
}
```
