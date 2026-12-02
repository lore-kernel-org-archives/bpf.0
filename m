Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189845;
	b=X1AuLHjhPSHRZrnKzcFYt38T1T4/u0AboFHiiePscXUiQNwRhhtzO+xtOCJf83/ySrnP
	 4PpCf7adaKnxGtvNBzEG27M0Cnbsdf2/aBBQey9Z7tsgM7j5refkL2dTbmA/KfavMf3Qa
	 pDoV6lNOu3q0QZNJs63Rn2Srj9tN509P8fg6wOCQW7jDqOV6sjZWfeV4WAQEEFvQ8gL7v
	 JBJQ+5T+qquqKU4w1L+qQrOOBKlG7QIEjM7JYD33cG9edKf8S/kLgV8fkgKCHskYLCy8a
	 b2oRNurpN5cG25xUI0yEq2rH8HS175bVgfaKxW8FSssJj6Wpi7kQfql5sm+xj+ZufXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j9FMfjq7bdAhKOOj1oHaSPcQM/nc5Y/zdi9cLLAsaxs=;
	b=a+3l07TsJ6Tkyo+Lq6J5NvmTw3SX41xgA6QYqyUl/8pm8IQ0KQSL4YS7X1ws0kDl+z82
	 upiOT8IrYRZIZFL8rx7slZHlJM7LC73EYBJHtrdHknFaqIocuMHJAq20sTNF7yZdT2lNc
	 hgxKBVD89d+MGNNgvdzOU1cPYxQTHDRMaMufvd61XlFjytYSCXbIFiDaRIvfwPgpDVAc6
	 2W2Ji1D9YPQXNxNyScTP5lvHx6Gt/Ni8lVQOC2oZk/fBs2lg5xoCwJG4NPRLeO499gi7k
	 aLR4VHeBVliJv2DPrt+NLU33Lfn5a9V39ydoqvcI/q/94JduL+ZzOt5+ejjUTm84C/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBFqJhkp;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA13606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 05:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBFqJhkp
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso5476475a91.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 21:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796189844; x=1796794644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9FMfjq7bdAhKOOj1oHaSPcQM/nc5Y/zdi9cLLAsaxs=;
        b=hBFqJhkp1E9LYDeYxVne8bqd4fDmv3XCjWcbURr19Vl3OHcy5c6PAecR3JRslR7IEO
         ADY7R5/Jpfj/XAWRtsfo9KV1c0MXw2+g+VxbCardtqQLC/EhAns+bXnybEkcrPVbbR6X
         mgcWzI+oGUZ0ffuEKYSto7c2W0egOG3Z4lTdZl+gegkw84hfytJAg1eOm0xe800XzjB8
         SzY8CHonaIm9GhJoV5esJV/iL8TqF6nDNpANP/nbeqQ5gfBlQPHGp8DwZmsdx1BYLkKe
         alWmhk851ulOMH2nQFF+FZiJDh3uVme/AYqCz+lYgF//Tcr9cuJQS7EtZjcdULcROMYn
         7NLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189844; x=1796794644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9FMfjq7bdAhKOOj1oHaSPcQM/nc5Y/zdi9cLLAsaxs=;
        b=UzVTnC6tVD4ZnbmXin8A/E59ElmEir0Y2qRrw+Z4r9yPZ09BMvn3K90Hx8q18DUcuu
         EA0ttyRvS2VFEs3gM4kXxpbZuEiMHBEHirZpX6LhUSm2971uuNhPkF51qI+hg+dtZ3da
         PvUef+KX1yVgzWjdESOcBm1QgQA1VwpzRoDdgLxQpMco+mQaxCg50Btg+xaVjtpzsAeU
         1QXFhQWoHRf8cBGb7rSUiXZapvWyfl/9x3Vixm3z9a2HBOwiDkxLwsxGhqKxUinx8/vq
         jnAnKSLigdITYE6ON7TE8fM4gsDkiSZemlzHg+WkzquJdjT43kz4mLZEo1qa1rVHBjlN
         yuZg==
X-Gm-Message-State: APuU4Z8AxcAIOHKr/0jwe7REqopMPWZg5a3EoMy/zBN+T1v/xUdQbtRe
	bwCGdvQ+1zk+Rw/JgeNOPWWbDhyzlRVGzTXYmsoVxIx3BIViWrUbpT/P1CpvGHGd
X-Gm-Gg: AZFdTZeDri1qVodSRKIB8Q0l1dSwe3ePKVcVQb30h1ZupqW2KcIvMjLIBrUn4DD2fPl
	PiQRx3HVWH30ZOOZKLDBh1afgWGYhPXeZ6/5gyTgqKic+YdRhKgPCLOwMglG3RoDyYYCgSytNOn
	HW7oKoiqtsBLWIQq5MNp/aIBoaDEzPWrJOArk+p3sDeTG+KigusHhoPoA+bU1rpUN2FT4T8x9B+
	LI1iKZlM18R/fgoF02b/Gv2B+KX4XlGnNH2QuaswQ0cVhj740HaDpwA5+bqW71I9vOwkvdfvQ+x
	XoMwf6ReOL2CBJRarTLt8+BMbX69PQEkoOX6ScKkKUKdRhfv97LLg1VPElaPCeng6tGQFpYrb1+
	QCGc687ERvjnubLinnXWMwcGPQAWXyrDEldP/Nag2oyFOKSaODAZVHKLX///vbb/9mU7KNu3g1j
	KdBgF0Fl8X5tgA1Zvm4iSUOXzQ9IAIxJ7f4Lkd6kfcKOQR8E2zGNQ4JXf7cRf0TmiR6TbVNRQH6
	/0ds2mB5kIRQxt6lFwsj5rlOm/9nEIYIIH+3eUH7OBpzFTjEgI8UTyj3SSEe7DF66RMd28FXzLu
	c3IY3sK/pP4GlLEM3QetBxM04XTkLjtycDmVrVCljmUxlRG+zmP8hF9mklINiMknHWHvsXA=
X-Received: by 2002:a17:90a:d2c7:b0:3b4:1a5f:8664 with SMTP id 98e67ed59e1d1-3b41c97aaa0mr35763703a91.65.1796189844080;
        Tue, 01 Dec 2026 21:37:24 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm21712673a12.23.2026.12.01.21.37.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 21:37:23 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: ast@kernel.org,
	andrii@kernel.org
Cc: bpf@vger.kernel.org
Subject: [PATCH] bpf: Bound the resizable hashtab batch buffers by max_entries
Date: Wed,  2 Dec 2026 13:37:20 +0800
Message-ID: <20261202053720.92474-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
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

__rhtab_map_lookup_and_delete_batch() allocates the key, value and
element pointer buffers for attr->batch.count entries before it looks at
the map. count comes straight from userspace and is not limited by the
size of the map, so a lookup batch on a one-element map with a 4K value
and count = 65536 has the kernel allocate about 257 MB, and
count = 1048576 asks for about 4 GB and fails with -ENOMEM instead of
returning the element.

A batch never returns more than max_entries elements, so clamp the
buffer size to that. The regular hash map sizes its buffers by bucket
size instead, so it doesn't have this problem.

Fixes: 16b4d3e2fb24 ("bpf: Implement resizable hashmap basic functions")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 kernel/bpf/hashtab.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 6cdd8e1dc2bd..278718d1948b 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -3503,6 +3503,9 @@ static int __rhtab_map_lookup_and_delete_batch(struct bpf_map *map,
 	if (put_user(0, &uattr->batch.count))
 		return -EFAULT;
 
+	/* A batch can't return more elements than the map can hold. */
+	max_count = min(max_count, map->max_entries);
+
 	key_size = map->key_size;
 	value_size = map->value_size;
 
-- 
2.43.7

