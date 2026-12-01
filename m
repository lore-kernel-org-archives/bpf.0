Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167302;
	b=RdMcf4LnBuWEb9ldVXl+IiYPJlZ+FXZe9hDBg2fSgJGHQN3Ug4VGqRTWCZ7qDOpmuLfg
	 4ic13MJTIFttmVuDGFVX70DnfvNGTJ3ZKLInONr2c3YGdknMBxVWAh4SY+tdVtOFYNZqL
	 xeb5Q0nc/Z2ugPKicC6HNW4IM5xpiMrIPvOk1QIDDUOsAGWHQA052gDrSJbDexPxFq29+
	 5YzmCFGyz7CBf6fy4IZQM+jk4fzv+fDbSp1HZgxOYtKPz5SBuOg3zCmrTPh9S2+clLl6Q
	 vCTL+2j3f411syS8tJjMIf8fiyw+aiZoo6zuD4SEwTqyZ+AZBRY6yULlQAyaIrFA+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VhePagwECsXRh8eSuofvXdHYvkKoxqASOlWaWDRD2TU=;
	b=cgQaTrSXUkzjKzVOHHLurB4lcnJRZt/RiTeO4kZzyIV1KMl4jMNVkvE96J6XJC5nu8xF
	 NKo3qR3AMH/zBf1w0Q4RZeCV7lFpG+XMTjcyP+lSDSzp5Z+gCXowyBKuTmbgEQ1uAUBTQ
	 G4oKWQoP3bIdu4Vsh03hz8ro560PaNY1JQ/hXJRiVdqnianHw8V9wGQDUOQBcDtrnJIGO
	 D9lX6XFB1NTZ0IgKy1SCMG62GM1SUJYUnbUFSBk41snpZ1wjF1/Z9HwwZ3ko4jHMLdXKK
	 NaKJXoboWKObkcIQEqSnnd6NPBmrrCseYRx4b6HW1sakq7g/949yDQOQhIOkOlBOaQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RN4MxgUz;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F0060A263E
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 23:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F0060A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RN4MxgUz
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso11961448eec.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 15:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167301; x=1796772101; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VhePagwECsXRh8eSuofvXdHYvkKoxqASOlWaWDRD2TU=;
        b=RN4MxgUznYgD6ulEhCqcscI+B/sKQVZos4gKTCOmg4uZZV/DTTzQ0QSo+hI9luOuLW
         I8089xejDDe5EcUC5Imu/t40TswM+i1jKYpZIKa+FTPf++/VcDWKVxpJl/jh25PaP3ci
         mHxONaZJFxwPoGeIo7nmG3Pvwqh0tGi6e9QjwetNLZ8HIemYh5+oNf6ScGNUMF7V9InA
         DKgjYy0eqbQvHJA7J/oY0Ln4S91fU4sv9x7b+U/8i/+15EIwEbOpUV4Yd+S2qyUZGPBc
         E2mK5QaQDnGsJsmVJFb5prJjs2Q3LRUn35qMecqVOrlZ3gnCmm2PmccAaZtSMQ7q+igJ
         7gag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167301; x=1796772101;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhePagwECsXRh8eSuofvXdHYvkKoxqASOlWaWDRD2TU=;
        b=Nc1DDu3MLMLLTPe/lrp2TC7x1bNq8TEWRLREF0vptdmsuL14XwFqeY4XHUTo7mVBeZ
         D9okvwYxQQ0+qD78FWRfmiZvbdut8edEszwn/W67GWfE5uuyN4CXJUClx26SemazZZDE
         dytrQK0KlTH2dmyZKddCCCjW1D4dVgVmdSxoq3ZK+R+v62g3j+M3Yb7Y2c5PFSZ2iiMR
         sDclvE72+n1gtANNHoJ/hXvStGMw5lNLTPn5OhvuRIad2FZWs8NnfYyNbD8fO0rZ65Vy
         SBhmGnb2gAuKVYglqmbX5gq38BpR2RV7sswgQ+e+Jm7co9udKEwPQ37bdTZP+H+j/oCP
         v9Eg==
X-Forwarded-Encrypted: i=1; AL+hErH06pX7cC75FKINQuqva/UqFfret/ddua1raSeo/dfwE99A7qCWyB41FbCExBEIvXIV4/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LmjV7ctKU/BvaJ+r08IZ+xF/6FPoxekn6SgmkT23ulkFlfw1V
	dWtIgMVeQzNROKfo1ekJdMXu9da9h7CJLBTC+RYHtLkeaZkkWS6clOa/mQQTaGSOVTNOlZBipX6
	zxK1QYSrKkA==
X-Received: from dlbrj23.prod.google.com ([2002:a05:7022:f417:b0:18c:3061:3bca])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2706:b0:192:a481:361
 with SMTP id a92af1059eb24-1b5568c12e0mr37503790c88.7.1796167300986; Tue, 01
 Dec 2026 15:21:40 -0800 (PST)
Date: Tue,  1 Dec 2026 15:21:06 -0800
In-Reply-To: <20261201232116.1988791-1-irogers@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201232116.1988791-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201232116.1988791-7-irogers@google.com>
Subject: [RFC PATCH 06/16] KVM: riscv: Implement kvm_arch_vcpu_get_ip_gpa()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Marc Zyngier <maz@kernel.org>, Alexei Starovoitov <ast@kernel.org>, linux-perf-users@vger.kernel.org, 
	kvm@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Implement kvm_arch_vcpu_get_ip_gpa() on RISC-V so PERF_SAMPLE_HOST_IP
translates the guest PC to a guest physical address using non-faulting
guest memory reads.

Read live CSR_VSATP when the vCPU is loaded on the current CPU (via NACL
shmem or hardware CSR, falling back to saved guest_csr.vsatp otherwise)
and walk Sv32, Sv39, Sv48, or Sv57 guest page tables (including Svnapot
64KB pages) with execute and U/S privilege checks using
kvm_vcpu_read_guest_nofault().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/riscv/kvm/vcpu.c | 103 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 570b6864e94c..fe9ceec6a7c1 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -17,9 +17,11 @@
 #include <linux/fs.h>
 #include <linux/kvm_host.h>
 #include <asm/cacheflush.h>
+#include <asm/csr.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_nacl.h>
 #include <asm/kvm_vcpu_vector.h>
+#include <asm/pgtable.h>
 
 #define CREATE_TRACE_POINTS
 #include "trace.h"
@@ -249,6 +251,107 @@ unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu)
 {
 	return vcpu->arch.guest_context.sepc;
 }
+
+gpa_t kvm_arch_vcpu_get_ip_gpa(struct kvm_vcpu *vcpu)
+{
+	unsigned long gva = vcpu->arch.guest_context.sepc;
+	unsigned long vsatp, mode, ppn, pte;
+	unsigned int levels, vpn_bits;
+	int level;
+
+	if (vcpu->cpu == raw_smp_processor_id()) {
+		if (kvm_riscv_nacl_available())
+			vsatp = nacl_csr_read(nacl_shmem(), CSR_VSATP);
+		else
+			vsatp = csr_read(CSR_VSATP);
+	} else {
+		vsatp = vcpu->arch.guest_csr.vsatp;
+	}
+
+	mode = vsatp >> SATP_MODE_SHIFT;
+	if (mode == 0)
+		return (gpa_t)gva;
+
+#ifdef CONFIG_64BIT
+	switch (vsatp & (0xfUL << SATP_MODE_SHIFT)) {
+	case SATP_MODE_39:
+		levels = 3;
+		if ((unsigned long)sign_extend64(gva, 38) != gva)
+			return INVALID_GPA;
+		break;
+	case SATP_MODE_48:
+		levels = 4;
+		if ((unsigned long)sign_extend64(gva, 47) != gva)
+			return INVALID_GPA;
+		break;
+	case SATP_MODE_57:
+		levels = 5;
+		if ((unsigned long)sign_extend64(gva, 56) != gva)
+			return INVALID_GPA;
+		break;
+	default:
+		return INVALID_GPA;
+	}
+	vpn_bits = 9;
+#else
+	if ((vsatp & SATP_MODE_32) == 0)
+		return INVALID_GPA;
+	levels = 2;
+	vpn_bits = 10;
+#endif
+
+	ppn = vsatp & SATP_PPN;
+	for (level = levels - 1; level >= 0; level--) {
+		unsigned int shift = PAGE_SHIFT + level * vpn_bits;
+		unsigned long vpn = (gva >> shift) & ((1UL << vpn_bits) - 1);
+		gpa_t pte_gpa = ((gpa_t)ppn << PAGE_SHIFT) +
+				vpn * sizeof(unsigned long);
+
+		if (kvm_vcpu_read_guest_nofault(vcpu, pte_gpa, &pte, sizeof(pte)))
+			return INVALID_GPA;
+
+		if (!(pte & _PAGE_PRESENT))
+			return INVALID_GPA;
+		if ((pte & (_PAGE_READ | _PAGE_WRITE)) == _PAGE_WRITE)
+			return INVALID_GPA;
+
+#ifdef CONFIG_64BIT
+		ppn = (pte & GENMASK_ULL(53, 10)) >> _PAGE_PFN_SHIFT;
+#else
+		ppn = pte >> _PAGE_PFN_SHIFT;
+#endif
+
+		if (pte & (_PAGE_READ | _PAGE_WRITE | _PAGE_EXEC)) {
+			if (!(pte & _PAGE_EXEC))
+				return INVALID_GPA;
+			if (kvm_arch_vcpu_in_kernel(vcpu) ?
+			    (pte & _PAGE_USER) : !(pte & _PAGE_USER))
+				return INVALID_GPA;
+			if (level > 0 && (ppn & ((1UL << (level * vpn_bits)) - 1)))
+				return INVALID_GPA;
+#ifdef CONFIG_64BIT
+			if (pte & _PAGE_NAPOT) {
+				if (!riscv_isa_extension_available(vcpu->arch.isa, SVNAPOT) ||
+				    level != 0 ||
+				    (ppn & ((1UL << NAPOT_CONT64KB_ORDER) - 1)) !=
+				    BIT(NAPOT_CONT64KB_ORDER - 1))
+					return INVALID_GPA;
+				ppn &= ~((1UL << NAPOT_CONT64KB_ORDER) - 1);
+				return ((gpa_t)ppn << PAGE_SHIFT) |
+				       (gva & (napot_cont_size(NAPOT_CONT64KB_ORDER) - 1));
+			}
+#endif
+			return ((gpa_t)ppn << PAGE_SHIFT) |
+			       (gva & ((1ULL << shift) - 1));
+		}
+#ifdef CONFIG_64BIT
+		if (pte & _PAGE_NAPOT)
+			return INVALID_GPA;
+#endif
+	}
+
+	return INVALID_GPA;
+}
 #endif
 
 vm_fault_t kvm_arch_vcpu_fault(struct kvm_vcpu *vcpu, struct vm_fault *vmf)
-- 
2.56.1.915.g69d5ec7298-goog

