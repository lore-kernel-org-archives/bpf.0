Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100004;
	b=GOJ2FYcsQRBom+q4BlrCG9u/JvZ39Tha0l7vQPM+Mos9okG1g+OMfxkSUqfz28tlhG76
	 2BtWogXDTfOslLYnm8ESnllf+AW2XaaeMjEXVtaQDC6N70NoXuKLXdYLDXYQTC7b27Cqd
	 0uAR+SoT/SyC+IuWcxDpi4Zyp+lnPdIhqCjt5RDBEqkr8Um3I7iZZ49N/4V6xGMCqRlFz
	 qRPZKGh8uQXCOGbdB9u9PaQUmeMJlLU6z4hT501ngBfYC0o6lImzOe9Mh5atW4VV3U0xm
	 7UaQRbii+3E6OytAJ5sKI4L88w69dLm2ADxnP899NFe7mo9XW8bd/M20oPjiYm8o+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Xdy2S/ADupka37xXGnonIKapP5fpxPeW4gV0oMS3apc=;
	b=aGPFZUSg6kHZYHyuHFs/tr76b6YTVRVy7uC0z+y3yV8831/iHxIK99GHKBI4/nvINWMO
	 i+nqA6Gx6f250swKodbwdo313QX6YdWf2tGqyzxmKvPJ8R6pk2YnjiaI9eBVphiGJaJ4e
	 oIZ9FWFzLx1HeFPSut3U1tIdAPifaTOhRAzDlKCFrCHLcqRBCobXWpz57Qnw8vNE9J2oq
	 0GBrWVA1Z46VTfLqadeVfYhvzxIVC5ByEUbVOAETMdz7DdpH3Xl9P2r9OgW7ug17HLwDF
	 K6MPGKzQLD2wuKAvJZqJdAKd5m5DekQuCeBm4Se5LyRc07HiVfKa5WG4YApGJ4ggTVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiube9AR;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0D5606A32F
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiube9AR
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8537148fac.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100003; x=1796704803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xdy2S/ADupka37xXGnonIKapP5fpxPeW4gV0oMS3apc=;
        b=tiube9AR+uAAr/rlo971KSbCTrykUPT1LBCSCGcgzD49UxINucpb8do6lD+lkLFpPA
         owxiTDNkuaBUbZpeOmPMcdM2LqFo2kKHZrKrtRxwfQayC2JaSwXOkD88srA/ZXOKSpH5
         8fFkmkMk39omQPhRrHf1CrfzXSCjhiDXkf9NAf5T9o1DUK4aZKvkEzh7ik3cmU9mkPrz
         RCnazuLxkJLoI0pCJVtVriMjYYREAFBWtE+49NgANqlDVoi421LQ2/zTCirpuSEyRHDk
         keoCzpjvjkg5Q8nQNG7CvPxvEtf3cK88oB+ohdGSVAt0di5M7xapu3AvP+w0rEkiibTQ
         NsnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100003; x=1796704803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xdy2S/ADupka37xXGnonIKapP5fpxPeW4gV0oMS3apc=;
        b=aSOJEFerqNGE2S33z2UjkJgGHmj43sszpTa9uZDvjxkQP0ysoBQWBg0c6x2kjMhjbK
         KqagrqddYp5+4mfwSRHk7fnYrTBpLokgfHvOGk5yhe0uKr731g9DYMbXTnX1JJeQjEHc
         9836SOKwsB/TOv8QHs4sA+hN1gz4LHQDlLZCBI8qSxgrW+JA3OHRTSkl7b2kZIWTFwXX
         2yY96KCymq1YRJjGE0APw34d5GXJgZNojFxpCVGFh0AsbX+cBUbmIqKmk+JsTeQmyCEJ
         L+yRZDUZQz1/rK/OjrYOzLThWbhe9Og6ZyQvCKohh6JyBI33sn8mEwNQReoUcGIsne4e
         UgdQ==
X-Gm-Message-State: APuU4Z8ccHlCgkOSS+zxvI+olJOsHiwyLxhT8FwgQRUwY0ViDkONj+2G
	CHbrfmf0U3kgjZjI9ySoPM/lbE+AieQnvnyveEx5Mn1UA60VlEEpgqhKtbZJH7AAUiw=
X-Gm-Gg: AZFdTZcWkM0yTSanj7ZiZ1brC0HaDIYkb1H3S2i3+3cuE5d+OWTv2NwGApOJIxzRFew
	b9Twa4mhFzkJryhffj6Ex/UIxe0RlmNAf5KGvbMFQI/FOo4mwZnF44Btq3Q1TxcV+/g1K24g5I+
	42Wd6XjeTSQkLdac3FR+VDVPFn6OzdI4D48CUKmoTfq+U6sH6K7I5FtIbH4vDxCU3Z8xmDJ27b0
	LYgQ5zBzWKjvnwehyf74vG1uyS9mxofC775HjMM+w1iUwNaEnyL51sJ0K6wD0GN7xdwTMdZ1Jzn
	W8xwfWKLRUlnplwfz4zzT6dUTWOyCZA4nBSgfO+LpAKNY3vBJnHo3C4kfuAKx1/4W4XSlEU2tu9
	/am8AJLv3Ure3bjHNc4PTbIiH2bEsbMqkBZ1EKRBC5qKyW2Pu8W+CwL6rr9taUrhentgFoQLDZ5
	c5WdSIJHg+wmuK4WT2od7mbw2jNqQUybN6FLAyvhwsGoAgrgikHaq5TGOWnQhOpyoZAaD8d3QWl
	piIbCilzYaNvNUjz/F9EXNlpbAsoIKlN1tDfchHbEnjUS6IxCrQYWidZraK8InftVLs320YC9f2
	JjDoEv46zQ0u1jYVV+yqBJht3uRSlREG3tZi75aFE0WhmdZXM3G7TS2WDb9qhNSa45XBbq3+Jkv
	knbIYyYSCSUARXz6Pr3l9BsIQE/eIrX/DLHEscpeIUbbePn3f/CcQrzStXQ==
X-Received: by 2002:a05:6808:30aa:b0:4d6:90f3:74a4 with SMTP id 5614622812f47-57a0c0a40e2mr35430433b6e.47.1796100002528;
        Mon, 30 Nov 2026 20:40:02 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5e::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a362575fbsm27430837b6e.17.2026.11.30.20.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:01 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 03/73] bpf: Reject bpf_percpu_obj_drop() of a type with special fields
Date: Tue,  1 Dec 2026 05:38:30 +0100
Message-ID: <7d37dee2d2deb25c39ab1b565f226e5822bd5682.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2038; h=from:subject:message-id; bh=u4KOxnUoepsFvdzbGn4sCSm+7PzvZ4wyqKQIgY+dM7c=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb/bFKjePXQZc08rvM2jNfuXJvuLNTtEU7/KvHEb/c75W fAvqKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwET+KzH8ld2TPv1XWHrEg7UHiq3DLC WfZh8paNj47tqPhRba+9V0hRgZXoVzWycp7/FXieBxljhsf9uqPmTr8aP/a1R/mdaW75rICwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A map value or an allocated object can have a __percpu_kptr field to a
type with special fields. No such per-cpu object exists, because
bpf_percpu_obj_new() refuses the type, so the field is always NULL. But a
program can take the pointer out of the field and then has to drop it:

  struct val { struct bpf_spin_lock lock; };
  struct elem { struct val __percpu_kptr *pc; };

  p = bpf_kptr_xchg(&e->pc, NULL);
  if (p)
          bpf_percpu_obj_drop(p);

For this call check_kfunc_call() records the btf_struct_meta of the type,
and bpf_fixup_kfunc_call() expects none. The load fails with -EFAULT and
"verifier bug: NULL kptr_struct_meta expected at insn_idx 13".

Reject the call in check_kfunc_call() instead. The program is rejected as
before, now with -EINVAL and without the warning of a verifier bug. The
type with the field is still accepted, because refusing the field would
reject maps that load today.

Fixes: 36d8bdf75a93 ("bpf: Add alloc/xchg/direct_access support for local percpu kptr")
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/verifier.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index c725fd09490c..89fd40ce1bca 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -15952,6 +15952,16 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		}
 	}
 
+	/*
+	 * bpf_percpu_obj_new() refuses a type that has special fields, so no such object exists.
+	 * A program can still take the pointer out of a __percpu_kptr field, where it is NULL.
+	 */
+	if (is_bpf_percpu_obj_drop_kfunc(meta.func_id) &&
+	    btf_find_struct_meta(meta.arg_btf, meta.arg_btf_id)) {
+		verbose(env, "bpf_percpu_obj_drop type must not contain special fields\n");
+		return -EINVAL;
+	}
+
 	if (is_bpf_rbtree_add_kfunc(meta.func_id)) {
 		err = push_callback_call(env, insn, insn_idx, meta.subprogno,
 					 set_rbtree_add_callback_state);
-- 
2.53.1-Meta

