Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201167;
	b=aVVLh16VeEr1Ap5yBezQQzhTyPeHjJ4o5ndK7oyoxKalnfi+gtIQb4f5yUTy1rlNfSfJ
	 OOHwTtYXi7sFz9VdyQr5rb+3eHgr4CiN1KIL0TkugdOy+Qr+k2wYpxENQIrx/YJFyQZ7h
	 7JAVBaghN0P280idHce6eMCgKtu0nkJ0FbRTueVKQljUQ7hJIreuHy3x1zOt60g4w8L6E
	 vPH7h8mYzB1r4zVp7KVfYpmwx0CcUkoilbAQ8wKEaLRNNNx0zB/3tYexrggouvnfsZFEJ
	 uFxfkXm9IUQ6thkVFQ2cNV7Mjth2dGHVhvANMey8LkR9iY+X6Za+rds14Q7NhhwOeOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1VuzOwkX6qkKEckY0W+r2RaEswQjDn7B8qFA4d1FKlY=;
	b=AaCQfENVU8GANMHdwe7VapCkkj89dj385RDre9ANMb9+43GgLDdjftdrrlU15hfh3yOi
	 VEYZaAVeIBDaCQr9NswFO5AwkyFe3Y1b8+OoTwfCU2SbphM0vcmPy9BJmZ0n/fMEI3cWQ
	 WHInWet53tnL5OoZ1QLiG/u5WD5+B1GTy4x5FJYGBA85lebK+Z4dlIujmMyZBMQ1ghzog
	 g5zMh7XEPKi2bqnp1tBKCqWvfvF1bQ6lGYruStfXwcWEGtleG5kXoRawuC/aoqO9rvhNR
	 IAKX1tXfQkBaBOJcLTKPDw6Y7k2TeiExT96O5fZyIPQPhfKTOsViWJV9wvg5lKzFwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw9kUv11;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EB5606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw9kUv11
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1029923a91.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201166; x=1797805966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1VuzOwkX6qkKEckY0W+r2RaEswQjDn7B8qFA4d1FKlY=;
        b=zw9kUv11gh5D3Y1EJZhf9Wj7YaKiECqGCDiwoQvGOJ5WoKYLxL1U9KNP/OoVqhs4oI
         G8Ns0cbaa88WI3uJZXd7zQaipz7dWSWxIC0qoTc98fr6IJP5qFbWeQwb0nTl+hrfH3BO
         RmnIU2Nrhjl0vFfo14xRWcdqEIXjXGCHB2scYOBuJFvQ1GWO8EdCEg3W/J5Ydzd6yKA/
         gh9gT5CH3C9fpjfosITGZCu3LqEOG43TQQten7vC2URzT2lFIIE3hZsFWkrotjRddib/
         bHqLfyPS3QqPZBkAL/GV7LreaBaY3BNhk0DQog6fd5R+ZtU2a5d6PyojDusrTNlbtMbG
         jcNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201166; x=1797805966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1VuzOwkX6qkKEckY0W+r2RaEswQjDn7B8qFA4d1FKlY=;
        b=dGBdQF9CZE9RPsYFZmHyKQniny+BfD5k7u5mzvIGR30cZgU7W64BVNMIf2l057eZTX
         DpxUTr6zpzwu8v83kR8yMwTJAF9duzUc7ygmA58wnWMGcPAZwpi4aZ5TQOJn5h1rO4eU
         xd8kqPk38lJ3028ygcba0GxJ7cgJyMwA/wDYnpTYsNVXrr+XkDUk1LsjnC4weEnn7o2S
         5FJTPcgWME8A96rNmIUgyfIqPWB6lkiifCBtIBI3pd/LK7Z16HRFtZJIgWF8LH1iSsWo
         dMxh3pcH9ck6YiFqCHT5x334yU9PHxNAj6cJctIj9M/h60k1fIIKXXHHco8earLsE9QL
         MoJw==
X-Gm-Message-State: AB4q+uHigO1c7mtoWJ5Y6bLuXC35b6jd99yvjul+zUOyX3Qd7EEeWCES
	W8opLaoOD3qtiijNWjdwo7ytesXG7bKKWtju00C3GQWjwNcXDX4/sHkraTnpXw==
X-Gm-Gg: AZFdTZeZRoraBEWl/e/yQA0qLpP1cOsFhcxlLdLyirlhK4vtawZfpgEJ0mJx89ZMxit
	yVeApkTeSDRtM9ZTEHWfCJqdJkRcOrRQsUU2VmWQnm9uPCgC63SClBE7mkN9O94W+q21ExR8HbB
	lkbSpT1s1aBOLw01XNYWOLZQB0h4DLwTZyENTGCIk/mNrSJTTEMUGqyYAOaeCKU88Ne8oSdjW0W
	APtyXfRC8H1hB8Xmfbm8FoPCjnrAthTevpVsrPOJQb6bgtRluRbVXmUfFotKErkadwKgggQkCmj
	cEd3d+OjTjveLNpJUGAwVO3lEGq8RIwDAA+Pdew99YveZlDlfAOc2OeUNveXLrvrj1t9Xv0FQ4P
	jiDxNo1+PCKAd78CA0uTdvbAKKU3GIpPHz/MUpgSf3SV274T/+0j1NadJ1lpCx4NIy0yDgZHbbV
	gGhANSOPuPbZ8/zLmY909GpKJSsw7p+biE44efIvGkVjArHpfWrVXUseRw0xvnVFGEH72+mNj/B
	flcQ2N2xaFUgoSxZCpJA5rGJCkskiuVBgZedSNpTgER09dENkM1Kf8LY2z5JGAVJCBd34NVXUZr
	aQHohfcK+CNFFZoFnazJU+9rzsfUt1rT8wEvYP+jBZ/BMFSBtj6jYzsQ9xeKj0xqejAMmAgReYn
	x1Y9EzSCRlfcnA4mEmtBOpPaxrs6amfz2aWjySRzbisyYR5dQdoEWbO9DmM5zrzCyFti48U6hQz
	GiT4Lm+5t++OPNfGaKTfhU
X-Received: by 2002:a17:90b:558f:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b8ea0108b1mr3040126a91.61.1797201165979;
        Sun, 13 Dec 2026 14:32:45 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d6137esm24150385ad.1.2026.12.13.14.32.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:45 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 12/22] resolve_btfids: Remove -EINTR and -EEXIST from all tags
Date: Sun, 13 Dec 2026 22:31:16 +0000
Message-ID: <20261213223126.3689016-13-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

-EINTR means "a signal is pending". -EEXIST means "the object exists".
A skip returns these errnos without a signal or an object:

  skip bit_wait_io() with -EINTR
    -> the uninterruptible wait_on_buffer() returns too early
    -> jbd2 frees a buffer during I/O

  skip nft_rhash_insert() with -EEXIST
    -> the pointer to the existing element is not set
    -> nf_tables dereferences that pointer

Remove both errnos from all tags. The scan already does this for -EAGAIN.

On x86-64 with clang this removes 156 of 17187 tags. Another 432 tags
lose some errnos. brk(), munlock() and munlockall() lose their tags, but
a program does not need a tag to attach to a syscall.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index 9222c7feb2b4..1a2130d2cd59 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -181,7 +181,8 @@ static bool *find_bpf_funcs(const struct btf *btf)
 /*
  * The codes of include/linux/errno.h, 512 and up, never reach user space. They,
  * -EAGAIN, -EMSGSIZE and -EINPROGRESS tell the caller to retry, to go on or to
- * wait, not that the function failed. Their numbers are those of the kernel, in
+ * wait, not that the function failed. -EINTR and -EEXIST tell it that there is a
+ * signal, or an object. Their numbers are those of the kernel, in
  * asm-generic/errno.h. The errno.h of the build host can have other numbers.
  *
  * ASYNC: the function may return -EINPROGRESS too. Then its -EBUSY is no failure
@@ -193,7 +194,8 @@ static bool means_failure(int error, bool async)
 {
 	if (async && error == -16)
 		return false;
-	return error > -512 && error != -11 && error != -90 && error != -115;
+	return error > -512 && error != -11 && error != -90 && error != -115 &&
+	       error != -4 && error != -17;
 }
 
 static int cmp_error(const void *va, const void *vb)
-- 
2.55.0

