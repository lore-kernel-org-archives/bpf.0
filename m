Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034202;
	b=N6DqnWj7i2Ap+H9C/PfzI0/jLtPbWrrEgG7af/2OQ+6hsJF46OaRDDt7sD9gX6VnKziJ
	 mmfz0jq1nWe4cMrwCpdIoQlFlMlkcRcTe6uUTS/ZgZS7eScTUEBgd1JsgjrRC4nrFmRKx
	 JrtYyNbD/TtfpgVH4CSrYsBNEYhbRHYG+mTp8g3O84ONKT5dGRCf2sdcKpwH8W07bo1ZI
	 tHlJcYH19fXsby+AhKVn68iAlX96k7Mxq+DTvkjX9bU2uKxjeqvHjpyonNGyrafYk94z5
	 hIYWlmyZL3YaXBqbrj+DcgOo19x9YjE8OoWOtMiWRMqYIc7MBUoXpvfe8MTFSiHu7Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=fD2bY24jtkhHvvaBWJCgEpJTmAh5x4WA7hiZj2jN0gM=;
	b=vivp76my3tgiH3VZGM5Weh/sacg4JcjSrAowa/h0FBtSnCNeSlImVmA34p2IJ32Ao686
	 z98/iZLYKKUv+WmyeBKxMM/nflRup83ICHNUGgOdwC3rX9TaSHftbSeFAvHU6JmCkbouc
	 +N2/N1ngPhAPxI06hzTAq91GDplQETQudwWuN5QTeiYUsQyrrg7/PlisHsm8C6mOi5JoI
	 w0pWrpAe3bbluauXJUcVHXc8gL5zrHOS/Z3gSRHSm0wWCd9xlRc6FN/Oa2hmetwsj1I3t
	 QhBOa7IWXVRb0W4dmVed52pjLT6r4xLUXm8FvghcJ85febrriPpOFoD4f80PcjBeCkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0zsP/pSh";
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790E8606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zsP/pSh
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a5ac28e9so523783a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034201; x=1797639001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fD2bY24jtkhHvvaBWJCgEpJTmAh5x4WA7hiZj2jN0gM=;
        b=0zsP/pShpoYMRJfgDtEfv8uBoP/yJByO0VMcGVBUi2odx8rbisiL1tH+8n4cWXpCIi
         wCrsM2MOgrtjuhqAZzegfhvixLFvfKYT8JRu5+MTsmTBuvUwYibJ3f9RVuV65dBp7vy7
         +hL7gIbNDyyRrl6A9z3BARPnKNWNTFeRW+Bkmjwv47cSl1qYGdZePdT4sOn7RirQDLMb
         XRC+ZPGqunnKYWLQF/aWcG/yxRFIV/+COJkV09xbbRipN0alh0bOZ8WrUWyZGcDQSSfw
         1Ap7YQTKXJV9aZdUdZAN0Qevb/vepoDLiT+g7Nl91nerJYNt0PIwoxn7HpuRu7+fgSb+
         gr/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034201; x=1797639001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fD2bY24jtkhHvvaBWJCgEpJTmAh5x4WA7hiZj2jN0gM=;
        b=lh81O8FpwCoXQOmTGfDtKUBSVzvWIBsFJ5PVfjIymudixG3VMZpqD+tJ+RVKiXdj1x
         VkbEyUGNp6yNVGuus1HviLFyp2RSlkJHxvUA4sxREv64zkPlLua5HsekJfs2nL2JkeH3
         WxzX7Lm8R6RrjBD8ikdldhoAkvi74ALzkILbhmuKjkAYTFsO6E4TtqXi6hhy/nBqKhuD
         8yRFTkjOBqNyCQfrjDn0EpHd4sPGd1XAbJzb7UTv3x7zyi8YHYDiE3ZAMVMRDeed1CgX
         962CVLTcBD1aJgND2XLh7FrGFOKVrDZhOcUUC9t4DdtuiEk13yc8ISdt7kV3/0pVQuiQ
         S1sg==
X-Gm-Message-State: APuU4Z9l9mgWQHO6VqWHj3VOVoaR8EfV1iiqKM9KhQLwJiTtcDKu2xCe
	+XAHykbRuHALFkO7T5ZfQNcx+nZaV4PjNZiK9OWZVW3sIhaHbyN3zY3xZw+j+7rd7Cs=
X-Gm-Gg: AZFdTZfALfWM8ZB3Mtal8v1dekT6UXIv6q/g71JmFdi4nK4Uyyu+zzqcadQLEQR4wB5
	CWb6enX4acBNjebEjh8LC/pHeugFOFZQDb1PsB9kMD6jQ3vtMcArWEXCrwu4+hAPeS14KgxQkcT
	SRfJiiSjgvn4czuIHUCG8JAQuSd6teYukHDwDHpfLP6ZLJSruCGmLi7MKQ4Xn/bHi6jhhkSxveB
	vQ1pSGI52A/uQtqwDjYbiBhI3UOXCoRcPweOCMeTOwgDCk1Uux8/Oadkfkw0mPO5xxVz9hiFfz2
	RxNHomk/DyonWqQuNGPS5Cl+84bfUcX6nYtf1+EpQY0QYFU0SphI6jn4nk66gVvdCnzLdxJ6Utl
	ga+XZeENaqlTqVkAL+JCv/7PnV7YHXJi6wwQr1L2tKIcuCzGIiolOJKPns0XFFACn3lzTiEcrZZ
	WqGHl/PUrX5C2ZAjVtdy6LQ+/VSkmvSd7aPtnq4rvaDtB/Hk5163zbaDwS5VWsXyCnXWccA/JMT
	fZ0tb92QAJ63I7iuD/SDMrvxyektodmsK1VRh7SIyvFA9Vn0+oiZZhJOH6qjipIa/fe0d6lFWen
	rP1p+CT4ydUHqufPcwlkJ7BuIH6VNG9Yvv1UR1ZuRPakfy2E4L2ZlL9Y9dHAsVpWUs3rUXZYyj+
	AUp0DFHl1Qc9DlQim77lSRgqtI7TR/TAV5mQo
X-Received: by 2002:a05:6808:3208:b0:572:82c4:55b5 with SMTP id 5614622812f47-57fc625c838mr5015791b6e.33.1797034201419;
        Fri, 11 Dec 2026 16:10:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:48::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm107218b6e.11.2026.12.11.16.09.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:00 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: BPF CI <bot+bpf-ci@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v3 04/12] bpf: Don't log a limit that a failed pass did not hit
Date: Sat, 12 Dec 2026 01:09:38 +0100
Message-ID: <dc0eb9a05ec3d0a8ee9a3c4588d88f002a9789ff.1797033492.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2510; h=from:subject:message-id; bh=soZmEFTskROSNGDatp1ks76s21sN72gvQILdEGwikHw=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumTzTq7dqTrY92fWWeunuTTeia+fPzvOffc8v6PNFBSIix f8PZjlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAExk2WdGhhcfbztF/PfdHxPsOt1ofb PikpZ+CxVx7RepiTP7DDVjGhgZmo/2mtVLCos/3TJ993sNv/Pbbn01c72/zqrnirTN/5PFTAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

At log level 2, a pass that fails can end with a "too complex" line even
though the program is below the limit that the line reports:

  pass 1
  ...
  R4 !read_ok
  BPF program is too complex: cost 2630826 of 4520302, memory 59178 of
  271657168
  pass 2

The first error of a pass turns the log off and lowers the cost limit
for the rest of that pass. If the pass then goes over the lowered limit,
bpf_check_limits() sets over_limit and prints nothing. Once the pass is
done, check_funcs() turns the log back on and removes the limit of the
pass, and bpf_pads_note_causes() calls bpf_check_limits() once more.
That call finds over_limit still set and prints the line with the limit
of the whole load, which the cost has not reached. do_check_all() already
leaves out its own message about a limit for a pass that had an error.

A program that fails twice in pass 0 triggers it:

  r0 = *(u64 *)(r4 + 0)         <- on one branch, R4 is not set
  ...
  14 times: if (bit i of r8) { r6 += 1 << i; r7 += 1; }
  if r7 != 0 goto out
  r0 = *(u8 *)(map_value + r6)  <- fine if the values of r6 are kept apart

Pass 1 keeps the 1 << 14 values of r6 apart. It fails on the first read
again and then runs out of its budget.

Call bpf_check_limits() from bpf_pads_note_causes() only if the pass is
not over a limit already. It then reports what it is there for: the walk
in bpf_pads_note_causes() itself taking the load over its limit.

Fixes: 3cb2e97f646c ("bpf: Record why a callee is cancelled when its call gets no landing pad")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/pads.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 25455fd508d8..b1556dd16c3b 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -3760,8 +3760,12 @@ void bpf_pads_note_causes(struct bpf_verifier_env *env)
 			if (plan->failed || (plan->used && plan_rejects(env, plan)))
 				note_causes(env, i, plan);
 	note_causes_below(env);
-	/* The caller checks the limits before the next pass. This is for a load that ends here. */
-	bpf_check_limits(env);
+	/*
+	 * The caller checks the limits before the next pass. This is for a load that ends here. A
+	 * pass that went over a limit after its first error has that error in the log, not the limit.
+	 */
+	if (!env->over_limit)
+		bpf_check_limits(env);
 }
 
 /*
-- 
2.53.1-Meta

