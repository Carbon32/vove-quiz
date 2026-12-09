<script setup lang="ts">
import { Mail, LifeBuoy } from "lucide-vue-next"
import { useI18n } from "vue-i18n"

const { t } = useI18n()
const contact_email = "hello@example.com"
</script>

<template>
    <main class="contact-page">
        <div class="contact-container animate">
            <header class="contact-heading">
                <span class="eyebrow">{{ t("contact.eyebrow") }}</span>
                <h1>{{ t("contact.title") }}</h1>
                <p>{{ t("contact.description") }}</p>
            </header>

            <section class="contact-grid" aria-label="Contact options">
                <article class="contact-card">
                    <div class="contact-icon">
                        <Mail :size="20" />
                    </div>
                    <h2>{{ t("contact.email_title") }}</h2>
                    <p>{{ t("contact.email_copy") }}</p>
                    <a class="contact-email" :href="`mailto:${contact_email}`">{{ contact_email }}</a>
                </article>

                <article class="contact-card">
                    <div class="contact-icon">
                        <LifeBuoy :size="20" />
                    </div>
                    <h2>{{ t("contact.account_title") }}</h2>
                    <p>{{ t("contact.account_copy") }}</p>
                    <RouterLink class="contact-link" to="/auth">{{ t("contact.account_link") }}</RouterLink>
                </article>
            </section>
        </div>
    </main>
</template>

<style scoped>
.contact-page {
    min-height: calc(100vh - 140px);
    padding: 76px 20px 88px;
    color: #eee;
}

.contact-container {
    width: min(900px, 100%);
    margin: 0 auto;
}

.animate {
    opacity: 0;
    transform: translateY(24px);
    animation: fade-in 0.25s forwards;
}

@keyframes fade-in {
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.contact-heading {
    max-width: 620px;
    margin: 0 auto 38px;
    text-align: center;
}

.eyebrow {
    color: #858585;
    font-size: 10px;
    font-weight: 600;
    letter-spacing: 0.18em;
}

h1 {
    margin: 10px 0 12px;
    color: #f2f2f2;
    font-size: clamp(2rem, 5vw, 2.7rem);
    letter-spacing: -0.04em;
}

.contact-heading p,
.contact-card p {
    color: #999;
    line-height: 1.7;
}

.contact-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 16px;
}

.contact-card {
    min-height: 235px;
    padding: 28px;
    border: 1px solid #303030;
    border-radius: 14px;
    background: #151515;
}

.contact-icon {
    display: grid;
    width: 42px;
    height: 42px;
    margin-bottom: 20px;
    place-items: center;
    border: 1px solid #383838;
    border-radius: 10px;
    background: #202020;
    color: #ccc;
}

.contact-card h2 {
    margin-bottom: 7px;
    color: #eee;
    font-size: 1.05rem;
}

.contact-card p {
    margin-bottom: 14px;
    font-size: 0.92rem;
}

.contact-email,
.contact-link {
    color: #eee;
    font-size: 0.92rem;
    text-decoration: underline;
    text-decoration-color: #666;
    text-underline-offset: 4px;
}

.contact-email:hover,
.contact-link:hover {
    color: #fff;
    text-decoration-color: #ddd;
}

@media (max-width: 640px) {
    .contact-page {
        padding: 52px 16px 64px;
    }

    .contact-heading {
        margin-bottom: 28px;
    }

    .contact-grid {
        grid-template-columns: 1fr;
    }

    .contact-card {
        min-height: auto;
        padding: 24px;
    }
}
</style>
