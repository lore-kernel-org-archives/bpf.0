Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005051;
	b=B8yjZUDTiPtmi39M5kmAMUZVREKquDOtF6lHmt5gpuXg/TLXwEGhWFzhA+tg8gxwNDo+
	 r8BDw91W0N/k8SpdO1IJdtuFjySEj/GwNx29uAVWfLfFCNyP3o1oKVSH0K+u/6Oin2ePg
	 +vlMBRcf0FIdbDJlLe9CFcs8YZX+qYXDRBY+/tWmGKL48k1s5MbG3OaqDST9EeRmpCPCR
	 1ZZ/RksD115VtG4BFgp0n8K+UsOh8MgUaM8jhwoB8DJV7dq/o2Cv2BZAV9mICebNWm6iC
	 gy8l0XZA+Nt4seC0bWhkwSU3fKhKJeRKladsn63CvoQk3ihvZwXtubd6QErYKmJ9hMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=T9alVnxsOJmpmpEL06I1SPjXd5x3nfDRqseIJNuW7jg=;
	b=V6NnaermHIfmN57bAH/KAV/lAGGOKfJlRjD3cs6r07aDJJWtdYWRhfaKZYcQ2cdZ5TQ2
	 LCjakh3gv6Dq1C4z3ESCh3opLlfZKQZIRqW4mKESazW8tMMclMN5ZEuURpTmHbT8wwGdA
	 99ej6fBByXIc5huGUUWrCbvdxjuyg/Ok7ehL9HGBVSl0kb8TDzzF99No1dX1lfaRoy0pb
	 jet/jrA4g7sYLmS1bhpLbA739DQd1SGLVTGQxc3T1Jgge7K712dftS+8yFqKNFGItAcA2
	 p1eD1TTXGYdgCrG8Cmv+d8543nwmFIdQbenG1IRn7SHQx09Um/kRpsAhLNwi5qNcAWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEPffFZB;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DDD606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEPffFZB
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso486348a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005050; x=1797609850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9alVnxsOJmpmpEL06I1SPjXd5x3nfDRqseIJNuW7jg=;
        b=rEPffFZBD3yEgCz/kjZMkdK3ZPv9AWAara2zdeqLoD2acCzgB38+A+6cwePMUvm8mm
         TJzOee39/vjBTtXmcV5Il5QLF3ZjYELOyg9wU5LcxdANtEt6yquCCpIFF3qZd8KeANn/
         900yaCT9vuQXHVVnXTlq9l80Zm0x/J/U0BMhXaKGv0yvZq8kGFl5KpABj+HrXkRoDSyE
         JoS940uouuRib6224oPIhDJCyAID+8WoDwJPqM8mBtXlgIIlYu8PHwN4tWKydMLxxFm2
         V3rClfgdmSAC5BBrOBk/i4PSetfnotFWrcV1xnYBGow0Q97mawmfW5EGMKkp71nRVYYn
         Z92g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005050; x=1797609850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9alVnxsOJmpmpEL06I1SPjXd5x3nfDRqseIJNuW7jg=;
        b=XnRDte/SUAUoyBhnxi75KoUBNi2EAw7sDY6N1HJnu9lMcdtmRnIdaHm1isIzDIos/F
         NdeGx3Vrurv9WmSnbomoMNYjBy/lGy8tBkrzU1XzOyJd9+6rVRjFvh5i46p6YU3QYatR
         vcQyqnbyKcOfmToLY29WmML/cW3NGVJIAVKeihpMZFQKLvxgVYh48zrvX0hI9CYoQUYc
         fgwcb3n64QsZx7xIrXm/1T5toMcAn8X9aN8Ih0LPCNqFP52a0w3vj2OErbXZ7g601Nt7
         h6Ty3PACRL+0qS4mpm1UohBMUWRNYbLmSSh8WobjmWFP+YqAkMgA4APf+pOLxIGUU/BF
         vbPw==
X-Gm-Message-State: APuU4Z+qu4tudXWob5fL/6930GWdWoTQ1M+ZOR6h9NUi/0HuF5Xh9W5D
	G8pzVqBsE3Cjhk5JqmQWSQR4mWt9M5y5eD90nuTKF+gb+CK+o9/en/3DiurTfqwTvSs=
X-Gm-Gg: AZFdTZfFOF3EPVWPh3Vrnx0dBJ4V3VdZbe5qvOsNlfLr/yrQrRlJUV54mhHRHwZKTLw
	oLx0mSSPEhag8U5WqY0dpEZlH7Wbsiv7OYku/ikot16l5vUFqaF+QFNL/B7oIkERHBN3fwo17jo
	nhycvUJXLmjsOcsTXi469GnMRSnzidgf1saySIX0QwG204omGOZ7mHYqiu1ibkJhzs8shFRU0JZ
	RFbO6eqJT3DiBwCSkgMJ7AUClUnXuRIwqcIKYgFIZkCOEb7C+v/pJts27oQwNbMvIj6Bs5es/Pp
	LkrrY1kuqjmFgRLpwyyRfRaEZYf6ZQYk5v8Nnq2tXBNzJX2Zri6l4ljI8+g+Cvv/WIBE5UdJRoG
	jvzYbp8OygVQmrsFoqWIzrXukVHkfOs79kTOYoQJ4/AolROelo+/6Tvd/PB8aIoCFqNQMO0eZuR
	4cglMGvKmEzI78XMc4oDvB3Nlf5jxEYBSAqHEEKWiqNM11aAvyyIT8ZbXu2MTg59OvJGVxJc8R/
	ZPiS3JaCBkXURj5s9DwIUOHGhX4GX/F2LL8opy+ipsbUqqVuMFCrqrUwvHgTn9yJWlRt2V4yLR5
	6ddwMSYrGj++8jny1daWmJHzizA43KURK70ISSJln3s184srW3VxjSqa9Dmux18DD0vCMIyvFH1
	WjwrQZYMAcFR2mjFlRYoM7SIfZC12YKSc39k=
X-Received: by 2002:a05:6830:438d:b0:863:5d50:714a with SMTP id 46e09a7af769-8645bf03304mr3357788a34.13.1797005050204;
        Fri, 11 Dec 2026 08:04:10 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:3::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d0f995sm1707971a34.12.2026.12.11.08.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:09 -0800 (PST)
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
Subject: [PATCH bpf-next v2 08/11] bpf: Drop the unused state argument of sub_no_slots()
Date: Fri, 11 Dec 2026 17:03:51 +0100
Message-ID: <17d3b877820d993b91d1b404a9ad43cb6820acbc.1796973424.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3787; h=from:subject:message-id; bh=XWTByQG5jVubACjQEAeADrmJUEauK/fn9MarCspzi/E=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6ceHqhAmy1oLyzzV27rNXY+L/4q7h9uq2QfbdmHnBRs8f azp0lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCL+RQx/eC7yFKf3Juq2P9bftOxg4v 7Ft+3Oid5ePG3Ne/bvy+zd9Rj+p07/KxPsrnH0xTvGTKXWuJCydqGSiztX/BR/uMswsFCRHQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

sub_no_slots() takes the verifier state that made a subprog lose its
hidden slots, but never uses it. It only sets the groups in no_slots of
the subprog. Remove the argument, and the part of the comment that
describes it.

Fixes: 61b90f8c27ec ("bpf: Let hidden slots follow what a subprog does for its caller")
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/pads.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index a348fcc26853..1646a2e79378 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1372,9 +1372,8 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 	return 0;
 }
 
-/* @sub gets no hidden slots for @groups, for what @st did */
-static void sub_no_slots(struct bpf_subprog_info *sub, const struct bpf_verifier_state *st,
-			 u8 groups)
+/* @sub gets no hidden slots for @groups */
+static void sub_no_slots(struct bpf_subprog_info *sub, u8 groups)
 {
 	sub->no_slots |= groups;
 }
@@ -1391,7 +1390,7 @@ static void took_locks_no_slots(struct bpf_verifier_env *env, const struct bpf_v
 
 	for (f = 0; took; f++, took >>= 1)
 		if (took & 1)
-			sub_no_slots(&env->subprog_info[st->frame[f]->subprogno], st,
+			sub_no_slots(&env->subprog_info[st->frame[f]->subprogno],
 				     BIT(BPF_PAD_GROUP_LOCKS));
 }
 
@@ -1416,7 +1415,7 @@ void bpf_pad_states_meet(struct bpf_verifier_env *env, const struct bpf_verifier
 		fb = b->frame[j];
 		sub = &env->subprog_info[a->frame[j - 1]->subprogno];
 		if (fa->took_arg != fb->took_arg)
-			sub_no_slots(sub, a, BIT(BPF_PAD_GROUP_REFS));
+			sub_no_slots(sub, BIT(BPF_PAD_GROUP_REFS));
 		if (fa->args_off != fb->args_off ||
 		    memcmp(fa->arg_refs, fb->arg_refs, sizeof(fa->arg_refs)))
 			sub->arg_refs_differ = true;
@@ -1612,7 +1611,7 @@ static void left_of_caller(struct bpf_verifier_env *env, enum bpf_pad_class clas
 {
 	const struct bpf_verifier_state *st = env->cur_state;
 
-	sub_no_slots(&env->subprog_info[st->frame[st->curframe]->subprogno], st, BIT(class));
+	sub_no_slots(&env->subprog_info[st->frame[st->curframe]->subprogno], BIT(class));
 }
 
 /*
@@ -2127,13 +2126,13 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 			sub->no_slots |= GENMASK(BPF_PAD_NR_GROUPS - 1, 0);
 		for (i = 0; i < BPF_PAD_NR_SECTIONS; i++)
 			if (frame_sections(st, i))
-				sub_no_slots(sub, st, BIT(i));
+				sub_no_slots(sub, BIT(i));
 		for (i = 0; i < nr; i++)
-			sub_no_slots(sub, st, BIT(class_group(ref_class(&ref[i]))));
+			sub_no_slots(sub, BIT(class_group(ref_class(&ref[i]))));
 		took_locks_no_slots(env, st, callee->took_locks & BIT(caller->frameno));
 		/* the same for a reference that the frame has released for the caller */
 		if (callee->took_arg)
-			sub_no_slots(sub, st, BIT(BPF_PAD_GROUP_REFS));
+			sub_no_slots(sub, BIT(BPF_PAD_GROUP_REFS));
 		goto out;
 	}
 	for (i = 0; i < nr; i++) {
@@ -2161,7 +2160,7 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 			section_ent(&ent, i);
 			note_acquire(env, sub, call_idx, &ent, 0, max(before, 0), true, true);
 		} else if (d) {
-			sub_no_slots(sub, st, BIT(i));
+			sub_no_slots(sub, BIT(i));
 		}
 	}
 
@@ -2174,7 +2173,7 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 			     count_refs(st, caller->entry_refs, callee->entry_refs,
 					BPF_PAD_GROUP_LOCKS), true, true);
 	} else if (nr_locks) {
-		sub_no_slots(sub, st, BIT(BPF_PAD_GROUP_LOCKS));
+		sub_no_slots(sub, BIT(BPF_PAD_GROUP_LOCKS));
 	}
 	if (callee->took_locks & BIT(caller->frameno))
 		takes |= BIT(BPF_PAD_GROUP_LOCKS);
-- 
2.53.1-Meta

