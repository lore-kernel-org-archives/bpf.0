Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968254;
	b=jYG4ewUq+vvpJyTGKsy5zH7/7gKWD4sFH/qlFne1frkBB17akGDoy7akkNFmfQCvBn3U
	 dNkzHEjQjAB7jlzezosf6WHT8uebaQn8znbUvAkqjwmuWeQFzJhDCI6viGG9AclR5Ik2e
	 QwX3unUS5mzFGJ6Q6SSPAfqjHBVh32BLobrtno1B3TKoKzdWLBQWRb2O8F4bPm3fBKlMw
	 psIE0ainOvQp8fzZJ6TsMBC9VGkZYrtzLbiHRdqneQ/vBdz1EzqhJFaD+qLWMKuPWMuE4
	 jxPHS1JgxMqJUusLtuyCQMrAvm8pxsMzP2zDPx1Lcfj8amyPYVJarITPZLN4sIegQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Wyx8bDT2dzjYJVaM0i1szvfSaMOZ2p0gXaE867kI71U=;
	b=u0zk6Ybdqz9gFxVzL7laevQ0wgMWmJIcqXj67K4Qold8/6Redn2wKd36E1liJEyxqxo1
	 wDQjA2c0RNewawVULtLes1M/EOn0HlKK8Z+NeP45eMIxctO3/sL2qOaThl0b0F7vARazZ
	 OX7H3/ehbg6jXDPGbBTbq9sQPdwzTJwVgAcLJxYM9n4DtidgZGir5+U9SQLPL4AvwIkz5
	 j4/10EUOtNzXtpibjNYyJoh0EQi8ROVPTflEwPTNAWmh7cjd9rPFdAN5cy0mSZBJtJu7U
	 f2qOUvq8/eIebayFip5PhkVxwXX1Bg8AIQPM/ACy/x79R74zI7rzA9C59IUFa8vFBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKS4cEgW;
	arc=none smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6CF606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKS4cEgW
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71af372c22cso130055eaf.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968253; x=1797573053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyx8bDT2dzjYJVaM0i1szvfSaMOZ2p0gXaE867kI71U=;
        b=eKS4cEgWZ/6aVbytvl5tqGWo4HPlBX5XBbA9KeQTdVCKZ1GSKHuJROtae3lpENnWTh
         1naRFoS/TqrL3fteyona+oiuRkhDhMCH9U0z/0hl4mjF8NO1cfUC+2JI3BR5Ykjm2XZG
         ICAJZZQwqFlaHI9pPq2Z3qaGWFepis0STyetWI5oWSVdVn4QDvQk5WvBTewGEbTBnzzc
         REiIxgYSGYbDyikiizWfz3Pi2r9TqFt7vnjVWTLg772Api8hIZuXrlGBr/G2GrnwS93S
         0rhWI2duBex87+FNbU0gi6Dkw3dTkm0Bfemb0MJ3eSuLqurBd0r8axtox3DCe5QfzZI/
         wltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968253; x=1797573053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyx8bDT2dzjYJVaM0i1szvfSaMOZ2p0gXaE867kI71U=;
        b=mA35y9Vcw1ObRBEJlJSmneATR39GxefnIkjEXkaoNIdeQ0C9wjZtVlV2Cw5oiLkUNv
         m5NraTECnUNWSzxtKzk74HzqQn5S2JwKVuQh8c2djq6mm4zetHTpFplFMtOj6r2gq8jR
         Hr7Xpb4+ISrGBSaGehUDrZ4ZzqHzxIevW6shyOWN6+YblzBqM6BKWzQT3ELNBqqaLV1s
         jifNq6aPYox7LQnupOmcxVLuhPGAWbhm34vzXhOb+s/3IY8JMGjJKE386ucfUqKXJI2d
         TmFa0ZPW1nxHN4cOwS73kcxOxw9P5KvX87yu6QDJO7ipj1oGs9MCVYzS+uOvZU15YgQX
         7vUA==
X-Gm-Message-State: APuU4Z+iCcViQeCpvuxoDn4MZkc/BlZ6/nNnAzkGstN3vx0KpVgxWcim
	8JXxicO35oxZCEN6KrLF4NAA1oAU5Do3T5UbYC3FaZvlcn+Ugm2HA5Vt4J815JrkH30=
X-Gm-Gg: AZFdTZeen+waAgMIJDm2+TVnqD9KNiyV91sSUzsnEB95SqAu6+tX2sHOxfxlN29XUm2
	yzKTzSHrfGIKJiKDBQ6xY74XCEkbcOaovMlcolEYASK+fIHT6w4rfA92byek7eSXaUyew2dALUS
	cOeyhVjhV0D47Cai424zZhNc6K+03/HX2o4W3M2mRaDw1WvLuWmcnb9uahvVtWCyU9QSTxuWJ1p
	yv97+ogZW+AQIOjQmVM9POQkovm9/62G1yP1ml/FME8mV0na67FPpeuCEsKmkW9G58dYuGYLRGu
	7WIz065X7Z3Lt7oYsPt9nmhoGh/LJqBvqeOLuX7q2n3orSx5+9+KuEfgKCZKK0hHklro1pzViM0
	hozlrcMJJWCMVC9No6xm8QZvbh4w7j99YX3yrDrdJJ6SMLsUqsi4AH9wsozl4DPqsQUrPHygcpe
	0zUMYicd/tjmOvhWNrLmuSQkQsTJPHg8RTVaSN5/7fiZ/ejhJDjkAZLQkJwbYqe05WMwxRO7FpW
	4a3S4T4FIMMWzPAOD1idLae9JI3YUNkgo+d4GMad6CJ9I3B2WBgg+9b/v742i0LgZ5dCRfbHqjz
	8OMzwFNfUosDJBx5gx/02jRg0YndLxeKLWaIf7Qg4448rLFUt7mPCiK2D3eIYvfeZWET0ghNRdl
	S0tvrE6OJl+R4NfEZzoCvVuZBitF6wqc9Cd2P
X-Received: by 2002:a05:6820:1a0c:b0:71a:eb63:f390 with SMTP id 006d021491bc7-71c4cf803d6mr1053523eaf.57.1796968252842;
        Thu, 10 Dec 2026 21:50:52 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:71::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507bcca3sm760324eaf.9.2026.12.10.21.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:51 -0800 (PST)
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
Subject: [PATCH bpf-next v1 07/12] bpf: Do not blame a missing unwind label for every stuck callback
Date: Fri, 11 Dec 2026 06:50:22 +0100
Message-ID: <0ee5e770467a66d5f44665ade18535500a79688b.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2565; h=from:subject:message-id; bh=qFFBvJ9kFz2fSQKkMcf6KfNv/1KACsOyXzQNxmKUesQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r1V7u1uhlVRA7FWzf+xhK5Z3Wiw9xFJ7dbfz0o7t6bcm XSnqKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwETktzIybP+rVDjtohT/pm7OF+a7+T S2nujpOBWzXGIG042SR4lJzIwMH3y33L3QfjhqKtPzRQyPvkz/8mN9xDf/spdLF+z/ufBADAMA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

At log level 2 the verifier names the functions that cannot be cancelled.
For the comparator of bpf_rbtree_add() on a node with a list head, the
line is:

  func#1 cannot unwind, the call at 14 has no landing pad for it: its
  may_goto jumps, its arena accesses are skipped

bpf_rbtree_add() has an unwind label. It drops the node there, and the
comparator is marked because the destructor of the list head must not run
under the lock of the tree. subprog_cannot_unwind() records
BPF_STUCK_NO_PAD for this comparator as it does for the callback of a
helper without a label, and the comment of the value knows only the
helper.

Say what holds for both, in the comment and in the log:

  func#1 cannot unwind, the call at 14 cannot pass on a callback that
  unwinds: its may_goto jumps, its arena accesses are skipped

Fixes: 06fee2f8f7ce ("bpf: Log why a call is a site and which functions cannot be cancelled")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h | 3 ++-
 kernel/bpf/pads.c            | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 95190c5a5cdf..3871696c701c 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -522,7 +522,8 @@ enum bpf_pad_conflict {
 
 /* How a subprog was found to be one that cannot be cancelled, see 'stuck' of bpf_subprog_info */
 enum bpf_stuck_by {
-	BPF_STUCK_NO_PAD = 1,	/* a call passes it to a helper that has no unwind label for it */
+	/* a call passes it to a helper or kfunc that cannot pass on a callback that unwinds */
+	BPF_STUCK_NO_PAD = 1,
 	BPF_STUCK_CALLED,	/* a frame that cannot be cancelled calls it */
 	/* a frame of it that cannot be cancelled reached its own may_goto or access to arena */
 	BPF_STUCK_AT_SITE,
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 95a3a86d1297..a348fcc26853 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -3784,7 +3784,8 @@ static void print_stuck(struct bpf_verifier_env *env, int s)
 	verbose(env, "func#%d cannot unwind", s);
 	switch (sub->stuck_by) {
 	case BPF_STUCK_NO_PAD:
-		verbose(env, ", the call at %u has no landing pad for it", sub->stuck_insn);
+		verbose(env, ", the call at %u cannot pass on a callback that unwinds",
+			sub->stuck_insn);
 		break;
 	case BPF_STUCK_CALLED:
 		verbose(env, ", func#%d calls it at %u and cannot unwind", by, sub->stuck_insn);
-- 
2.53.1-Meta

