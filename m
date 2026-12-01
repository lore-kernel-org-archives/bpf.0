Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167296;
	b=arGoTmCKy2OinjVRaFhFUViS1LGAtBSftsYdMetxsGJsyDakt3795jXH6E7qXjsvwpPL
	 zgQbcnRj6acmRkVRn+VusudhIL089zG4IKfTMF0ZiOqV14FKaj83DBLoDNCW5NAJn7dFl
	 r56LxQPIX/bHlM5bP6pffEbSR4g+hxgRxT/x6qwl/GzYvzb4lg9jh9QC0UBcRz+7mbyVg
	 ocIL/daxBsCY2gNnELV+NjNHKx8BnXT9mZ+P/JK7kmCWDLrx8HHGcl0g+jHOQBLv3MTTR
	 JmUHiPxBROVNuv1oZnFKhjGk5kH8PturomqP7Crq/6X7TI8jAMZX68WxktcGtnVzefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=K/H1NjAauKcAjBS43PT/T6L8WtAmUCA9JDQhWwMuTMw=;
	b=2uH2422Rhnm28IvF8R/bQ8XOxycouf4EZ1qIAS8N+HFtHn+RftA/X0hZlQDbEEZYnlN3
	 NKTZx1jYowfIsx9/cO2cx8pctSj6fX5yYKACij2pJz5joWwlLfe9ajgZX2Mp6K6jsR0U4
	 zuvfzQMDfPEAjDxIvHablj5jT1LYZV0PFkl1bYI9jT9X7AK/SqlHQKBrVteBII8U9pUAu
	 7weygFx4x9W/BXyHmeRe6473xE+00aq350jTlqTWnxkp3GbYwCfFtkNxp5DOmNg0/VYQv
	 GhZPnjFq11IlWLkHaUyG01cuF8cqiR0UahJiN79emC2qEB/dffvhART2jWFfRHy2uSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGJaXbB4;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EDC606A6B5
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 23:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EDC606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGJaXbB4
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso14491198eec.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 15:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167295; x=1796772095; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/H1NjAauKcAjBS43PT/T6L8WtAmUCA9JDQhWwMuTMw=;
        b=MGJaXbB435PrSTB88nRm+njxsBkLpjN53hKnDmSH0aZzvKERT5rpP8cAP8VtfGOagN
         NCK9w4MD7x5Yzpq2pVmfoUnlm2608lmoFKKcP76Lhjxv1WZJnQgyRa0nKLy0nMv7aJK9
         7Cnvlugx8oonQkUreStFcgcGTZ88eiHhXoZUYxVsttDq3+hnqt/MB1sxjZxaUk4iFARZ
         45ab5rONX0YcJPiZQPq8mzVrWDQTHddlLq+L8V4M9ehnaj7ukhdE+KsmTFPdWCH8KKlH
         VnLC7fDBOJNx8KBU4p8D/LVQScJMcQxUMCRvTnB/P876IFTXIpdY2MxUwsyiwOFk6PRy
         Jtvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167295; x=1796772095;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/H1NjAauKcAjBS43PT/T6L8WtAmUCA9JDQhWwMuTMw=;
        b=CsVowo9W9ClrKYQhtQOHkzmXEEmZrVsghLfzdzc4/wAKvfWwvzSdqlf7eymtAlykjK
         2STDccN6S3X+asmJ/zeou+S7HSbOW17HZtI3i23V42S8VWgMzKTx6wYseVqcDP6efzrT
         1txGITyTzRfYyUiEfK4Oxs9pCSCxUx4CG14fjmlHdVdqhBam+BRt07j3JkMAM1OgJ4re
         ZF/cjwVSwbRxLFB2BVm3HRSYE1wTyejQYRaML+gaCqSnknWXQxPweNxzBkCQ0f+h8egg
         wPHYnMTvFQ7RFQ1alhqBFH2XEd5WIysRf8A7X31d21t0VdzuxZr2t4GNd3A+a4TDF3x0
         23BA==
X-Forwarded-Encrypted: i=1; AL+hErHQjz84gBc40/ifDSv/XKnFD5a61DgGFS5ZKXj2UKpSz1ef+ggPuOtsQqaMiwPlkOViTs4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HAseatGtiQeHdRKNN9BibTkOHDU0RK4PZ3zZtD2zfoVVTNKlk
	99X/m6VFx2KuFdgcMzXDrCM1caj+4fMtaApZQXkyAzR8Ld76XuAl87TtddEHed5swL6qjo5y9DH
	A533ipGA4ow==
X-Received: from dloo13-n1.prod.google.com ([2002:a05:7023:a4d:10b0:1b5:35b8:3a82])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8457:20b0:1b2:42e3:e5f0
 with SMTP id a92af1059eb24-1b55689edb4mr34680140c88.12.1796167294757; Tue, 01
 Dec 2026 15:21:34 -0800 (PST)
Date: Tue,  1 Dec 2026 15:21:03 -0800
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
Message-ID: <20261201232116.1988791-4-irogers@google.com>
Subject: [RFC PATCH 03/16] KVM: Add NMI-safe guest-to-host IP translation infrastructure
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Marc Zyngier <maz@kernel.org>, Alexei Starovoitov <ast@kernel.org>, linux-perf-users@vger.kernel.org, 
	kvm@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Wire up kvm_guest_get_host_ip() in common KVM code and provide the
NMI-safe primitives architectures need to implement
kvm_arch_vcpu_get_ip_gpa() for PERF_SAMPLE_HOST_IP.

Because perf PMIs run in NMI or hardirq-disabled context and cannot
sleep or mix SRCU flavors on kvm->srcu:

- Pair synchronize_srcu_expedited(&kvm->srcu) with
  synchronize_rcu_expedited() in kvm_swap_active_memslots() and add an
  RCU-protected, read-only memslot lookup helper
  (kvm_vcpu_gfn_to_hva_nofault()) so NMI callers never touch kvm->srcu
  or last_used_slot caches.
- Add kvm_vcpu_read_guest_nofault() using copy_from_user_nofault() so
  arch guest page-table reads are non-faulting, NMI-safe, and support
  KVM_MEM_READONLY memslots.
- Add a __weak kvm_arch_vcpu_get_ip_gpa() default returning INVALID_GPA
  and wire kvm_guest_get_host_ip() into kvm_guest_cbs.get_host_ip.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/kvm_host.h |  3 ++
 virt/kvm/kvm_main.c      | 64 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fe300a22ab0f..c3e5366d01ea 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1468,6 +1468,8 @@ DEFINE_VCPU_MAP_CLASS(_readonly);
 
 unsigned long kvm_vcpu_gfn_to_hva(struct kvm_vcpu *vcpu, gfn_t gfn);
 unsigned long kvm_vcpu_gfn_to_hva_prot(struct kvm_vcpu *vcpu, gfn_t gfn, bool *writable);
+int kvm_vcpu_read_guest_nofault(struct kvm_vcpu *vcpu, gpa_t gpa, void *data,
+				unsigned long len);
 int kvm_vcpu_read_guest_page(struct kvm_vcpu *vcpu, gfn_t gfn, void *data, int offset,
 			     int len);
 int kvm_vcpu_read_guest_atomic(struct kvm_vcpu *vcpu, gpa_t gpa, void *data,
@@ -1821,6 +1823,7 @@ static inline bool kvm_arch_intc_initialized(struct kvm *kvm)
 
 #ifdef CONFIG_GUEST_PERF_EVENTS
 unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu);
+gpa_t kvm_arch_vcpu_get_ip_gpa(struct kvm_vcpu *vcpu);
 
 void __kvm_register_perf_callbacks(unsigned int (*pt_intr_handler)(void),
 				   void (*mediated_pmi_handler)(void));
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 83e727bf6452..7935d4a346a3 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1658,6 +1658,7 @@ static void kvm_swap_active_memslots(struct kvm *kvm, int as_id)
 	mutex_unlock(&kvm->slots_arch_lock);
 
 	synchronize_srcu_expedited(&kvm->srcu);
+	synchronize_rcu_expedited();
 
 	/*
 	 * Increment the new memslot generation a second time, dropping the
@@ -2880,6 +2881,41 @@ unsigned long kvm_vcpu_gfn_to_hva_prot(struct kvm_vcpu *vcpu, gfn_t gfn, bool *w
 	return gfn_to_hva_memslot_prot(slot, gfn, writable);
 }
 
+static unsigned long kvm_vcpu_gfn_to_hva_nofault(struct kvm_vcpu *vcpu,
+						 gfn_t gfn)
+{
+	int as_id = kvm_arch_vcpu_memslots_id(vcpu);
+	struct kvm_memslots *slots;
+	struct kvm_memory_slot *slot;
+
+	guard(rcu)();
+	as_id = array_index_nospec(as_id, KVM_MAX_NR_ADDRESS_SPACES);
+	slots = rcu_dereference(vcpu->kvm->memslots[as_id]);
+	slot = search_memslots(slots, gfn, false);
+	return __gfn_to_hva_many(slot, gfn, NULL, false);
+}
+
+int kvm_vcpu_read_guest_nofault(struct kvm_vcpu *vcpu, gpa_t gpa, void *data,
+				unsigned long len)
+{
+	gfn_t gfn = gpa >> PAGE_SHIFT;
+	int offset = offset_in_page(gpa);
+	unsigned long addr;
+
+	if (WARN_ON_ONCE(offset + len > PAGE_SIZE))
+		return -EINVAL;
+
+	addr = kvm_vcpu_gfn_to_hva_nofault(vcpu, gfn);
+	if (kvm_is_error_hva(addr))
+		return -EFAULT;
+
+	if (copy_from_user_nofault(data, (const void __user *)(addr + offset), len))
+		return -EFAULT;
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_vcpu_read_guest_nofault);
+
 static bool kvm_is_ad_tracked_page(struct page *page)
 {
 	/*
@@ -6578,9 +6614,37 @@ static unsigned long kvm_guest_get_ip(void)
 	return kvm_arch_vcpu_get_ip(vcpu);
 }
 
+gpa_t __weak kvm_arch_vcpu_get_ip_gpa(struct kvm_vcpu *vcpu)
+{
+	return INVALID_GPA;
+}
+
+static unsigned long kvm_guest_get_host_ip(void)
+{
+	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
+	unsigned long hva = 0;
+	gpa_t gpa;
+
+	/* Retrieving the IP must be guarded by a call to kvm_guest_state(). */
+	if (WARN_ON_ONCE(!kvm_arch_pmi_in_guest(vcpu)))
+		return 0;
+
+	gpa = kvm_arch_vcpu_get_ip_gpa(vcpu);
+	if (gpa != INVALID_GPA) {
+		hva = kvm_vcpu_gfn_to_hva_nofault(vcpu, gpa_to_gfn(gpa));
+		if (kvm_is_error_hva(hva))
+			hva = 0;
+		else
+			hva += offset_in_page(gpa);
+	}
+
+	return hva;
+}
+
 static struct perf_guest_info_callbacks kvm_guest_cbs = {
 	.state			= kvm_guest_state,
 	.get_ip			= kvm_guest_get_ip,
+	.get_host_ip		= kvm_guest_get_host_ip,
 	.handle_intel_pt_intr	= NULL,
 	.handle_mediated_pmi	= NULL,
 };
-- 
2.56.1.915.g69d5ec7298-goog

