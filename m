Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005050;
	b=A2zqmhWbd6Y1dG3CQM71mg6ZcdXyobNceyNL0AEZhlJscl7zHG64LBOufV57iNxxkzxO
	 GENgOwwMY1GYFKalIyzdSvbX5ooN+GNLS2KKxw1WUCqgYw/GBrTNpqwLwHaluNvW3qjAr
	 RisA20+pY0qb1E4uygVJPQDJtUa21l4uyan0Kv94Mog+hyVjZtKp/uG3Rwr7tcfWQGKUI
	 b+wEZvd6sq/TZAI/X9PxVLkQtimjCcUcQAOr+JLdsTnkVlAlPR28uX54eVGnpxtgatYzD
	 KaYgMy0KeEzstR4fhAFZB+I1g7ZJmby/wmTRg3MxfELkqyTRkDB752oIcyIdTuUmxQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=JBeSSqMaxnjq8kAwRh0a2p2D7OK7cT82uYpM9QiErAc=;
	b=G6xE+Oh9RbYo/RKbSpifaCLc+wSwCv6xnWEPykbbDF9x6wJy2ATO+PjUJ4ir9yl6htX0
	 f5AkavfyIfPnkkPQW/rcZhKhSm53zmDZ8gwQrkUTlRyRWUP+sYr7/m7ZvurptqEkSyV4C
	 DI4W2CjqWicvkMT1LT0mLwnq5mua8OCkaJEs7N4e0u7ax5lpQzwLPDCp7E7GD6LZg4X5u
	 MYD+L1CNztqOoj0Eg75IS5Q3909o/dsaPbxRyK3xt4BCUlb7WvYcjJAcr+gdLUnwtcHI+
	 kdHJ17EP8hjmF34vFcvrJYuLMFHXOF4w2IKbxhW++iCfPxevKvBX6oF02jQQ7vXL6zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HAlYKxJ/";
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1E7606A335
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1E7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAlYKxJ/
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-718facffeffso89929eaf.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005049; x=1797609849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBeSSqMaxnjq8kAwRh0a2p2D7OK7cT82uYpM9QiErAc=;
        b=HAlYKxJ/dWJRK7H4v0UNdEgZLPzgDLxUuk3LKww9FQyFtFIHdEBHQ3sCyh4/kW26DP
         PlUIPTGiqn+JzQ+aa5s5x6IgSUUIwRwCA4SEH4XbNnrSlLL9GmCBPdjhlJLwA+kOEr5y
         MEuRjR7bHtZOOx9yK+YOOqX+ylxyONTiLw7glpWyOYS5b36+sTQwLubJnJ3ZgPC3NY5U
         c/Vg7hge6hiqGXQ+FrQzqytnWqUBwkLvenFJJoAZFKPoXtSL1yzB5RtEWsUE1Daaxy39
         zph4z7g5JYMHfPYUaN2pqYksg/eRsCHRZqz30YW1RtjI/FbUqy1EN+ykpiF/4FE+mVYf
         7lKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005049; x=1797609849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JBeSSqMaxnjq8kAwRh0a2p2D7OK7cT82uYpM9QiErAc=;
        b=fQ+z+cOB0W6vK7HynfVzucnDva0cXoza9NjIKcpbQpZ32ZRojGNbgE3ypPSz5n5a0t
         fL9HwNQEGcv3vNEqWSyW/Fcc1FSJcfzhl1d1f9c6026jUdmZBo8vGDRMEoYgoL53SHMh
         v/h9Y5KTQy9GwtxNrFIqLK/uJbOWjSVZq8ug8mIRQgMAXg/iVTb5wNKsCxYRAY6J6cR7
         cdkqHqbBcUj8w2cuYszNAM6ifG4auxyXtxz8xOQ8NimcJdY9X5Xrwb7aIuvXLU6bQ41j
         /vP3A1lcYOCsMMGj0S+TjyMgHvC8sOmz5C9oLGy9HMD4bXxFPSdf10I84ChuUcq8isgS
         SaVw==
X-Gm-Message-State: APuU4Z/GoHo1BANnUu8E+x3bUTESknDf8ZRNpTPxGz+XdDzTNZApI7m3
	Hy4q/tZrL+3FWTJrx9GzTEIxjRzzcHuT2CfrASplBOorUXPJKKWMG3IB5qh6Vut3EfY=
X-Gm-Gg: AZFdTZcVR9xxZe9fxP2lpLrcuwe10SLff1i1CiSzkTT4ejqx4Sc5haMkswCxZW6fCbW
	afKo1oVzSaNIent1PJw/t/BlTod8soLKSmSKqmS30nhkUZqRZ1LUEhtPjvPsX7tJ0UaNdNqYjd8
	6Q59FKHgKC7NaoqdF367uPZtbNjxqL3oAHlfv9cCb9iVi7Q/ZTtBYwpc2nfm54AGJ3MDq6tg7wv
	4ttF9sJuJfTvZWE1B84/A3pjeF2YjLWs5kAMnK43xFQFJ7kgYkMMHQqKB6K0ueN9xO9nLSIotzn
	rJhwumMNvyaRX7i7TP/duILgeDWFyckS7EhORrskrf62E0+R+LdcbL3AP9Wl1kuZj7+OKcGIxdc
	GQtL7mpLmwuQ4FF2/zT9umY9Q2xOcRsyw2R137IJ8HsUR8BJ7Ndxudcn1iuGmhTRIj7sFwD0Z5F
	O1VsGsquF/3JH+I+dn/LriJJZfUPVPyRdFe2WkVpFwAnVTVmKKLz35ziShCrR6025YLPQ627Tid
	Q2zYA+pld9Nb/OOTmvG4AOU5DhBtk3w8acutfcg5a+IIyoXfOcol6xXuVXkWWZzP9d9yDKWjcTB
	ThZOxwMM0y0qb8l2gTTGHSRKwkSDzDWmGu36e+4xsu+C1DATgvYgm42+Vko7rhJWH/pxD8bOcIC
	8TTvWH8cW0P0hXsWwrUhZwg0pWECoBlkyzAkw
X-Received: by 2002:a05:6820:1846:b0:71a:e696:71bc with SMTP id 006d021491bc7-71c4cf25926mr2253485eaf.36.1797005048777;
        Fri, 11 Dec 2026 08:04:08 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d4836dsm1888429a34.14.2026.12.11.08.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:08 -0800 (PST)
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
Subject: [PATCH bpf-next v2 07/11] bpf: Fix the reason logged for a callback that cannot be cancelled
Date: Fri, 11 Dec 2026 17:03:50 +0100
Message-ID: <188b7f5b56d133a0a304bc570ad763a8f2347266.1796973424.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2597; h=from:subject:message-id; bh=r/8BNErnBXuuKMMecKCB/p+bNART7s8I61YXAiIkX/U=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6caFPWkz2fvOK5uiOuZM5HJ+bbxFq13isIrNCqc0046jf famOUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATMSlnOGf6k+di1em2bndbyjzlnFZvK 1yhvgLja2MLBJc3swTXdaWMvz3km6oCNzZ63G813nVvxbpksTKiYta7s77l+frcWfS0eXMAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

At log level 2 the verifier lists the functions that cannot be
cancelled, and why. For the comparator of bpf_rbtree_add() on a node
that contains a list head, it prints:

  func#1 cannot unwind, the call at 14 has no landing pad for it: its
  may_goto jumps, its arena accesses are skipped

This is misleading, because bpf_rbtree_add() does have an unwind label,
where it drops the node. The comparator cannot be cancelled for another
reason: the destructor of the list head must not run under the lock of
the tree. subprog_cannot_unwind() records BPF_STUCK_NO_PAD in both
cases, but the comment on that value and the log message only describe
a helper without a label.

Reword both so that they cover either case:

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
index 97d38c52a802..9c213759cdae 100644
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

