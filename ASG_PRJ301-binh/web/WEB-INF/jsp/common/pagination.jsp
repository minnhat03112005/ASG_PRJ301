<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%-- Container điều hướng --%>
<div id="js-pagination-controls" class="pagination-container" style="margin-top: 25px; display: flex; justify-content: center; align-items: center; gap: 8px;"></div>

<style>
    .pg-btn {
        min-width: 40px;
        height: 40px;
        display: flex;
        align-items: center;
        justify-content: center;
        text-decoration: none;
        color: #555;
        background: white;
        border: 1px solid #dee2e6;
        border-radius: 8px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s;
        padding: 0 10px;
    }
    .pg-btn:hover:not(:disabled) {
        background: #f8f9fa;
        border-color: #3498db;
        color: #3498db;
    }
    .pg-btn.active {
        background: #3498db;
        color: white;
        border-color: #3498db;
        box-shadow: 0 4px 10px rgba(52, 152, 219, 0.3);
    }
    .pg-btn:disabled {
        opacity: 0.5;
        cursor: not-allowed;
        background: #f1f1f1;
    }
    .pg-icon {
        font-size: 0.8rem;
    }
</style>

<script>
    const ROWS_PER_PAGE = 5;
    const ROW_SELECTOR = "#userTable tbody tr.user-row";

    let currentPg = 1;

    function getFilteredRows() {
        return Array.from(document.querySelectorAll(ROW_SELECTOR))
                .filter(row => row.getAttribute('data-filtered') !== 'false');
    }

    function initPagination() {
        showPage(currentPg);
    }

    function showPage(page) {

        const allRows = getFilteredRows();
        const totalPgs = Math.ceil(allRows.length / ROWS_PER_PAGE);

        if (totalPgs === 0) {
            document.querySelectorAll(ROW_SELECTOR).forEach(r => r.style.display = "none");
            document.getElementById("js-pagination-controls").innerHTML = "";
            return;
        }

        if (page < 1)
            page = 1;
        if (page > totalPgs)
            page = totalPgs;

        currentPg = page;

        const start = (page - 1) * ROWS_PER_PAGE;
        const end = start + ROWS_PER_PAGE;

        document.querySelectorAll(ROW_SELECTOR).forEach(r => r.style.display = "none");

        allRows.forEach((row, index) => {
            if (index >= start && index < end) {
                row.style.display = "";
            }
        });

        renderButtons(totalPgs);
    }

    function renderButtons(total) {
        const container = document.getElementById("js-pagination-controls");
        container.innerHTML = "";

        if (total <= 1)
            return;

        container.appendChild(createBtn('<i class="fas fa-chevron-left pg-icon"></i>', currentPg - 1, false, currentPg === 1));

        for (let i = 1; i <= total; i++) {
            container.appendChild(createBtn(i, i, i === currentPg));
        }

        container.appendChild(createBtn('<i class="fas fa-chevron-right pg-icon"></i>', currentPg + 1, false, currentPg === total));
    }

    function createBtn(content, targetPage, active = false, disabled = false) {
        const btn = document.createElement("button");
        btn.innerHTML = content;
        btn.className = `pg-btn ${active ? 'active' : ''}`;
        btn.disabled = disabled;

        if (!disabled) {
            btn.onclick = () => {
                showPage(targetPage);
                document.querySelector('table').scrollIntoView({behavior: 'smooth', block: 'nearest'});
            };
        }
        return btn;
    }

    window.addEventListener("load", () => {
        document.querySelectorAll(ROW_SELECTOR).forEach(r => r.setAttribute("data-filtered", "true"));
        initPagination();
    });
</script>