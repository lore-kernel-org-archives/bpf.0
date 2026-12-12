Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034205;
	b=yfZreOnihYJ2MwwggoFmi8to8s+/s79pw14+n8huf9UPne3RXM87OwUV1Bv2tNK0w7GY
	 lJHi9mF2Z7Q8uSDAs8azYTxbDl8d9a07pshpFDrso4VOw/DT3/ByEI5MFr6JqVC15iTi9
	 jZfrP0jh8zsC3l1TxIPILAjPoxWAqQSa5Nedx3yMtGc+O2QZskXXK3gueqAOVdBLPaQDg
	 8k9E5RFqpimfEAALERbic+qNjRjOK0Y+N3idM0ji5gFId1UIojI9IkO6nqhTmxBEh2YVN
	 cZmOnmKXWEG0jp1UXUdeYNSKgCtQyFZzJ2V0IKUf2hTwbMFEnUlGMyU8kueuOOc8ytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=s3zEdoYMsjXdAYQ75mGC2rt3IPTKUksKX4h1UP4m2Pg=;
	b=VYBhXCasEzimW72P+aEV83F5tV4k9Xwk+1gr2+VykTGg+x2JTD/nFh5mcKqdXcpEPAcv
	 bLYxWWMejcFQBd6V1OKyXkFp2EpHxV6qLT137qUIOhlBXesZ2otoirPeM+Ozw+tquzuRU
	 KwWjvwQ0GmDykTdywtP42sPDux08lOkwfa1uJPOh02GVIaL5J4fqfelH16TtbU+qh2SRA
	 uBHeq4Hu75r3GzEOKAi7DR0rxolRV/E6e+RWzLjiMGLOGjWmZmwZKUQpNeKu6UCoVG9DR
	 uKMk+m2c85qlnH4EC3gOmtThaBMIq2fe8unDpoEUG9iDvDdf/KsQQfm23GHRIzzNiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSjBR3uf;
	arc=none smtp.remote-ip=209.85.210.67
Received: from mail-ot1-f67.google.com (mail-ot1-f67.google.com [209.85.210.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B954A606A33F
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B954A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSjBR3uf
Received: by mail-ot1-f67.google.com with SMTP id 46e09a7af769-86156cf8a7eso924894a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034203; x=1797639003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s3zEdoYMsjXdAYQ75mGC2rt3IPTKUksKX4h1UP4m2Pg=;
        b=oSjBR3ufZmeeJAUA8isHRQI99sKImozjRJWwuCaUCCHqsJiBniAHxW/1d+cS5A62P3
         vuOmJkFUHTeXbE+C4kfntDPuqS6F334A+CB9V18LtAVDrciwoOjTH2lJw92yCkiKAgcr
         Tb/D6dNMXozj+EHUg+TZRq1Uk/n9aKCMsnFn0A2HFA/AA/f9AegjLa6OdSwem7cmw66k
         rOjNa81GZMJxsLjmYM+OwAxhyJmqD6qDbWPaLaacM15FB6Lq5QmFAl5SrP/vSGXZrOAI
         A1/FUMu8Nh97WI2EQEaIvpKUEzMrc8ja9VmwffAil/hJhc+NywWgCtBz2upfSK6HnM4t
         T1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034203; x=1797639003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s3zEdoYMsjXdAYQ75mGC2rt3IPTKUksKX4h1UP4m2Pg=;
        b=Lbbi/TZCeNDZ7H8VL56n0X9QOZX4jS2KvQ5mYjg4QjnPxBkd/phiM0deRjAwUgosyu
         Q6vQ+tuleyBD/O/0rjCX1xPPHfKgrqpIrx8B+5OVz331pDIDhkHDGWzZmiy2iUmiSRe5
         sujN3PINOAfI++rR6gxfRBSjRC+JGtAuVngKC/2eUB6ZGxTmYn+DeRVY7Q4Xs38X2oYm
         9X0jh8mVYgf3vNbi0RUgUbF4Rqb6whtO0/zoRbgtdItaZdl9hW+sIme8XHBPlCYIAy2p
         XcCmu5f1LqI1iS1FmePQqZHXl06rvF+LVSZ7ePeKfkFJ5pYDe5AHggVcOjLr1jgJOM47
         VAVA==
X-Gm-Message-State: APuU4Z/8bgAvrbdqheg2snZmFAfFcFmspJaZQeMa3pi3nIOagdte2In0
	pnIPZ8ALsfFp8wr54L5vWAphC4/IDIgaoE4g7DQm+ybgHvtwyWQunzJDwVrYQl4sGTY=
X-Gm-Gg: AZFdTZcvY4r4VFe+6FHkjr90brOMQnukyBAq4s+phq1TNbvOTasGUOQSXfI7HDiUiJ/
	IE96w26aU6Nwr1ha6kxDTrqyikcVXYMp8arykxIQPY9eHSr0xWG5htjq4QN3ne2mmOigezcwSHB
	afnTYkBvk87kHtGYeOMTPzA8lMzq3Hu51N7Y7F2NzBzIUREH4rwokz4Nx6BqAgEDQ4xlKuQfr1W
	LirLjyS815/0EG+ewnNob8HbTJ0xRu1roLZ3iYXmn2WNHYNppTtJs3QCVjipls/y2gXKuTixzgf
	1t4Q0gFPHadew4qLXa7tk44ClZCLwElOI57WSBcJVOeze6o191v/HoNRu+XQZf4cbydYVwHrACH
	l+I2xqnKcOmZe+xKhUl24/42QTvTlKQLa0QZze2UlpEeUxx6aHU0bOzQO+chriyXA/sC4jEG863
	3ujzMMO3UyCAFPpuo0sdHR5+D96ki+MhbPxxCCdf6SMyFTC+q8NyW8wCeSEIAFfqmzbjQh3RAct
	TZs2bOjIZce8zPJ4SgordV7sARXOjC+2t1w9LqKQkW6wduEhDT1QXvAIkQQe//IdafuOD9+aOuo
	apyqUX7GyNftZKybqehLdsT8G5gtO38KDSo3jjf8Z2rEYsojSOFQRqjSzRhCTzoAccJSG3PRkzQ
	GlZpG4dSWGYah0YDkUQcAMeMtqZHbuJ0xCWz1
X-Received: by 2002:a05:6830:84c3:10b0:864:4cab:5dc3 with SMTP id 46e09a7af769-8646c020f7amr516544a34.13.1797034203626;
        Fri, 11 Dec 2026 16:10:03 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10208sm118948a34.8.2026.12.11.16.10.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:02 -0800 (PST)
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
Subject: [PATCH bpf-next v3 05/12] bpf: Keep the cache of checked unwind labels across passes
Date: Sat, 12 Dec 2026 01:09:39 +0100
Message-ID: <3d151ecee69d987371e28ce80fa32a4744b608d8.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2409; h=from:subject:message-id; bh=cZ4oQV0WklenHxIb/8ybxje73B9jhfHOn1R1uiyYwng=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT3Q628+9LZybb85TWphz82ffdEP/G+ufSBnyH+OT6Vu+ m2lNRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACayJJaRYWvIlaWyFyYLbbxs9H9/1s fulV8kJm1zXnXIoUEyzjHoxyyGf8YbVr9h13xqtWuu+o1pW+fGB/vMmJQirXF+uwAzx9e7dzkB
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
index afb6fb2ba7ef..7e5e93963b16 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1954,6 +1954,9 @@ struct bpf_verifier_env {
 	bool aborted;			/* a thaw does not take it back */
 	bool no_mem;			/* a table cannot grow, see bpf_check_limits() */
 	u32 pad_skip_gen;		/* see 'skip_gen' of struct bpf_subprog_info */
+	/* the helpers and kfuncs whose unwind label was found, see check_cb_pad() */
+	unsigned long cb_pads[8];
+	u8 cb_pad_cnt;
 	/* What a pass writes. Each pass starts from the snapshot. */
 	struct_group_tagged(bpf_env_per_pass, per_pass,
 	int err;			/* the first error */
@@ -1965,9 +1968,6 @@ struct bpf_verifier_env {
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

