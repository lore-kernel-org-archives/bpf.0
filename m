Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005048;
	b=S66xGh+pzimli3S4reFLQOhAXTF5v4H3zKXG0E5DcNxeP4jP5m/Hhw1gv4h2+yFU9fAw
	 UNayKzcbFhU43144HGZrHEr2ITsOPFdlDfBS/k3ZMDG5+6Ni844NUhGDusfN5zGQ+Qxxo
	 I3FPyxAyCIIl32MnFLAdNqDZV4k/6pECoTLeJ5P1b7/tuJzZqS+ZZZF1LqCUUq+ou1DRL
	 6AZ72aj+Aa/osODVGS35x2tTUDzudr1qn0jZRizqu8WItw7Rz8DmyN4iQAWyztHRN2XVX
	 GQzp7Jw+A2Rxgpbergf81FMeJM5TqxXOtvN8P5l1Osbzs9gUf/zk5TaUuwxlbOOaTNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=VhePl4S31HN0jueHJVfbMURBCSOIpx7POdvtB+4nyHw=;
	b=sWAoPl8Oes5/hVOlQ6QyR5ANYgSQjlQv8CCTbKNRZPSUZRJyojsJL1IGW2Stm/NTWwQL
	 c3h/CS60fppXkgCatTzLN/2gfRJ395xzawECcas8U6wtW6Er5uDbDcACVJPVrU4mTB+gD
	 3YOm/V3Xd2/R+QzI/Q5SgLT7iSKPAZezg/UpjuiyLa+wG/JvS8A2mzUholdq+e6TEGL6v
	 yKex1QIo8Nh9YUOa9OrSGgZYldGVX9C60fPILFI1jFcUcJCv0ze4Aa2joDT16BFPQD2KQ
	 KMbYEF6jDESisztbkjUKA2iveTtW32Ik+GMQFDof1JEquBCsDd2ORbYpwr00mK6sn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRhNatsF;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5FC606A32E
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5FC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRhNatsF
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso486323a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005047; x=1797609847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhePl4S31HN0jueHJVfbMURBCSOIpx7POdvtB+4nyHw=;
        b=nRhNatsFuuCe4KA2LhcWb+ODJZGCQnpocJRUzqbaOSj5n3difnJ3jjtV5FyGbVKinK
         l0mFKfePvZxVNIKBErTPh1/MMyxf+0jIprKd4GcIBpBqcTLzJeeQQm8HHsnRa/oEgRYg
         KZ0PSb1307Z4LNnzpwoa3gHHXdGiYi7d0K53CmyRcTxyVheqfPciWmka/Af1J0p5/Xky
         TznnkBvWYu3WCzOaQvtu0dmCfJD0iHdrSCZsjVvAnC9cWlfkke3b17ueF/aRaMh60Aqz
         umLkoGEd7aqL9PiMVItn3DD/gh45glst7nrKg+GTppqPXLvevFwl6J8oH/Vo5OPVzSz2
         KXXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005047; x=1797609847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VhePl4S31HN0jueHJVfbMURBCSOIpx7POdvtB+4nyHw=;
        b=n67EsOIXsyrslaZWUXg+Sf6rpXBQxXB+GGs2n5bjEr+ZUVRwGDYwIfbTdu8VgJcWBc
         hJ8ucJYOSaZ3KBfdl0udAIxw8MJ8WEH4w+Y0cX7hIgI+H7uwGB0tzUIKNwaTykh4N2U8
         HIwinZyZPWY8AK057ucc8PG0rUkqYdLqw/BcM8QsWX2Kf9n+9ShT4Upywx2Pkz4zDuhV
         oVryIGEdvfb8HlAMXeDQCWKAnokaxAO7XekGhbSqFU5Fh1ADaU/9LLLm2vciMTBzWwlL
         o3WNMSIQksYRJtvV6h3wtV0AnUP0XADgkm5fvdvQqIG1nXVVW3Kb+exmP6HEMVWFBEuM
         jvmQ==
X-Gm-Message-State: APuU4Z9i8XVV+6C1MkZVC2fVeZJNECBtV248xCDiq/a0sVxg3ojYtAdM
	PrVW3jgQ7JnJJC4zGYmL89gFH5885yzbcrbEEWORxDigoGlVERhMe0wfbn6qpA0fEjU=
X-Gm-Gg: AZFdTZeq42MtPo3hP2vIP/ICJKJNMu3ImQm9eCqcmCF7M7p/dtpQ5K6DFo21DrbKoWE
	YhH3EPeUJ/YBixqtLe/CrT6QC6k5g6Q+oZwbPnHBlbI/LzptbILPJv6XnxmZP40emxX3sFHRkCx
	Y4ni+VmkPOKS1QL6sMSJ3jhn29pi9bb9hkM4x6b6ZXdA1w0ZPkg9GRRfNOJ2kZ58A7zkDGZ6TFX
	tEMTzgchLtxhpaIgINxjDtqbtbNMN2qvGpt0iQ7wOjyl+Av9OaxbdnzNeGgEFlFrO+mNWSmdFJx
	h+gjLaCS+4RBI4vRDKfbr5Lxvr1QyPs/NDAFgSOj3hsAtTeQ0gC+Dkq7HkpqTXqV5N9Jfqg7b/+
	+f1XkkGg6fHZVDhg2gbfISgJhpUpfAm29xuS2JD//Jl1M1ve0FYtppMeVThJWPzM7VNKpQpiid5
	kByYkwzz8ZMgNwlmnCZQosm+0ubfnh7GIO5pqJGAko1/ndmOsloCjn13PGAqQ5CLlBDH4hQ3tqu
	LDMEgvNVYJpoBFwCcdQx9IHtvcwE4dfdyAi41UpptZO58iWKCZATgK+9Qv2u6W/ZtfWEx7i0u80
	pqKoIcbLeLIZpM285dfT7yY6qGeNIbrJYPpsp7kby+b1kTiJ2YbsoLimORMmpJSYDJfUl2EL3Fy
	xgknixG6FTO/paDIDQEuaq1CLqhnG3SH5gdFn
X-Received: by 2002:a05:6830:441f:b0:863:f069:4b91 with SMTP id 46e09a7af769-8645bf03f0cmr3292729a34.11.1797005047372;
        Fri, 11 Dec 2026 08:04:07 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:57::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d4836dsm1888380a34.14.2026.12.11.08.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:07 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v2 06/11] bpf: Keep the cache of checked unwind labels across passes
Date: Fri, 11 Dec 2026 17:03:49 +0100
Message-ID: <3b52b80e78f9157f1b3e9f6e2b2162a6a150321e.1796973424.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2409; h=from:subject:message-id; bh=ndPa2uxknYPNOCVEb079IF+ZHWBUeve+Pxxy4V8WiaE=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6cWFXaqfslTO8gYXOz67c37PjcPhe+c7Ds/eZLw5mr98y I/9XRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACbSW8Dwz/roF5PDQkVbHuTPk5h1PO fjmeRv9cJ8djslt22X8X20QI3hf8UrnsqKF9YTn+1QfyKfwKUYe62oOyPu6gGjpERf+R9LGAE=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

check_cb_pad() verifies that a helper or kfunc which is listed as having
an unwind label really has one, by searching the exception table for an
entry of bpf_call_cb() in that function. Functions that pass are
remembered in cb_pads[] of the verifier env, so that each one is checked
only once per load.

The two fields of this cache sit in the part of the env that
check_funcs() restores from the first snapshot before every pass. So
each pass starts with an empty cache and searches the table again. A
program that calls bpf_loop() and needs four passes does the search four
times.

The result only depends on the code of the kernel, or of a module that
the load holds a reference on, so it stays valid across passes. Move the
two fields out of the per-pass part of the env.

Fixes: 6e2b51cb4ccf ("bpf: Check that a helper whose callback may unwind has an unwind label")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 412087908d5c..97d38c52a802 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1956,6 +1956,9 @@ struct bpf_verifier_env {
 	bool aborted;			/* a thaw does not take it back */
 	bool no_mem;			/* a table cannot grow, see bpf_check_limits() */
 	u32 pad_skip_gen;		/* see 'skip_gen' of struct bpf_subprog_info */
+	/* the helpers and kfuncs whose unwind label was found, see check_cb_pad() */
+	unsigned long cb_pads[8];
+	u8 cb_pad_cnt;
 	/* What a pass writes. Each pass starts from the snapshot. */
 	struct_group_tagged(bpf_env_per_pass, per_pass,
 	int err;			/* the first error */
@@ -1967,9 +1970,6 @@ struct bpf_verifier_env {
 	bool run_over_budget;		/* in one of its functions, see find_failing_path() */
 	bool restart;			/* see bpf_flow_next_is_no_bound() */
 	bool guards_late;		/* see bpf_flow_needs_guard() */
-	/* the helpers and kfuncs whose unwind label was found, see check_cb_pad() */
-	unsigned long cb_pads[8];
-	u8 cb_pad_cnt;
 	bool pads_late;			/* a global subprog unwinds: see settle_late_unwinds() */
 	bool faults_late;		/* a site is not what it seemed: see check_arena_site() */
 	bool pad_releases;		/* see release_frame_resources() */
-- 
2.53.1-Meta

