Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850418;
	b=mF+xHkJYzNQBP8PAHDz+yiPKQMg7hO3iaI7h1YuzvhKNDX/8uCDTlY9Cr2FlQmxnecjz
	 /6dtEUWVKHfTMWL9R/yoYD7fCWt0CsfZdWZLHaa1Hqdz6SvNx1zfFX8g8tiXkhR8HQL+9
	 fGQidzbsDIVKO7KLhwx0TFuSH4EPlz6Kmi7YAvD+AdDIE4auUPscNCuViSxnr4FTlpCtI
	 NFpq66BrO7k5kvCoDm1/vHYUvwnkiYk2wv5z8+UzXPiJJkD5wJneY5moq5zy4PAcaulY+
	 dOaLiZ0Pd2yTnREi0zYw0ecRmIcDjiePEUKVXpHpMilWXGs/AA5VFx6AWQrAt713D5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d58y1IGSzP+2ysWGhEbuKWcKz4U7eeFSJ1Gv7xMx5/M=;
	b=xLnFjD51DI0mz/93toGnEAP8dZy0ah9aqmCz9eTF53ggFwBU+yQY3ObcihNxk1VZdMmg
	 Ya6gO2hBQnTkH+/8CtYgvG6qLqzifvoczKL1Ba/Gvihxnd57PNfXkr74A+XlGBgfTS3WL
	 ZnssEtBj1Ay+VAlDzCZ14pZ1meXC4wfQQuIxSjraO/jnTZ3bdoPlSx82eCpZABglrrEzX
	 5pV+Mjjgyf8VlGDnLeq4tVZ0toLr2+qLBfLfxP1R1FStTjylNPhh5UxuHCkDBJ58XxQq/
	 Ja9V+2BMr6CyjlefOXAnkUIXyuJes081AUQWpImK7YLtcTfxcgvT1xg2vBQwUY7iK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=tJfLmKD6;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F201606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 21:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F201606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=tJfLmKD6
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so622241a12.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 13:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796850417; x=1797455217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d58y1IGSzP+2ysWGhEbuKWcKz4U7eeFSJ1Gv7xMx5/M=;
        b=tJfLmKD6QRdqVLr2AH0ji1N5pw12SwIA5jSW2FmsLX9/dHGGbPekL0V5yvcAiB/6yW
         2pizM/CoeVOXQRUMhsQRaoqB9FhpRYkjstbE+P4VfKC95Zsegwjk8b29y1bYt0uWLs5Y
         QTPkl2CTXRerHZ9Nmu8cSOMYDn6OWNtUD5nthEV+psnU+dCKk3cA8tixHzqxmOafugOD
         xbpfw59ZsTG0Jowpr7MIrXZP7JI46fFY8mNta6/YTR3R2fjF7R8Fk5jDyxxdRt/S9HFZ
         Up4xyjf4D9/c/L6f1CGlwsYoqPe4a4lX/1cc4uv9JmiHbNs1aIkXTb6slk3PRrVyCFVb
         LYrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850417; x=1797455217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d58y1IGSzP+2ysWGhEbuKWcKz4U7eeFSJ1Gv7xMx5/M=;
        b=wDerSHx6b7M140VdjyHVIqiLwqV4K958JU9zDF64/qWOIGlUfFAUf/eoxVuX8qOIPj
         Ljxf00EaIdTeJ9gOltbPFYTbf8Tu/m+QsUI3eMGrSxdRQl5X8VdE5kKOcjgVzkzKZr7h
         2pzQ4KIxbrp/YwuiOI0EQiixfij32TRC/OZCeualW3pUJ16iIjy2OYt+aNAsvn1AInL6
         bekYsdhW3RV++jqBrOse/gPugLZLzHLnaxII8oIM548OOdLz8GId2gwHUIb703nx5C6W
         GVNmER0QP0tIaGOxb7S2hPg4DD6NVQRwK7PC+KlFdH/9ukyiv5ja3X26wrnvs6VQ98I6
         3J4Q==
X-Gm-Message-State: AB4q+uEXO79rUMxKmZD4bpGSIoY2I/5VTrEWpKP+f8EI6YyAPHjVFaqX
	2l5ojmXWbmqFqFDbG7t9NEGizuYWeuVAukVrHGjp7wgMqXR1ljMzdVziEWdB+IrdwCGrZVP71bZ
	EFR/h2d4=
X-Gm-Gg: AZFdTZefQxeGM1dsjGG/6NG+g3d8TM7NawgNafMnUkV5LmBclI81svN8ULi8a3QDVxH
	vvr/wI5wMSAOW4peA93ltqq9FxYVwyEjGQNW2dedhkLRZy/V+1oBhFnn5TtMl6DYUUDXdWd+2ID
	vprR9dyrSgs5vwn55TvVhTzwf3fDDG7KB/0uicx+v0tTjjhnFEXrxYBZfr94xm+619pFSYcU3gQ
	uycDGQyLFXzNJOe63wGAxjqVvk6PhyvQ+TXjgqHcneKaqD/8CUkAh/ZzxNbKFFr4cdyxPFKAePB
	6iGn3RXyYIcFjYkd5sy2H0wI3ydRoLfQj6P0By13k3yjg6ImQa1Rv+ZrpW6vjUyuAYdznxtkZYi
	+ESdUbNWmicRl0mmDBioA3HTsffwl+XWmPn0HH3kFYFEpsGTZxF2mFlC2ApJm/LHxy9Xd45nZKy
	dX9SRqKfCcv19Qe7z6Kk87WdvNjkB71EytfWTAXtY7kgKRtY6k85HrmZpE0Yah16dgVXToKHFDF
	zrK0NnMTjqWR7lPFzFAjAO+sPpuEUHLC6UX6PtWOOoC5dGdII+7G5Z4jh36+zrmEk5P0LuaQRrA
	tEUGoVFRLE/z/AeR0F2wgWe2AM9eosRB1ZdXquFoSL6sh9F0Bch1SJ5MwsPiWN4GBnH1LxH++Ho
	MowLBVSIm66lnKIbU47Sn9G32f0Q=
X-Received: by 2002:a17:90b:4b83:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b86f38ca92mr4207754a91.62.1796850416885;
        Wed, 09 Dec 2026 13:06:56 -0800 (PST)
Received: from alpine05.ht.home (107-190-31-93.cpe.teksavvy.com. [107.190.31.93])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05289f6sm173105a91.3.2026.12.09.13.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:06:56 -0800 (PST)
From: Emil Tsalapatis <emil@etsalapatis.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org,
	Emil Tsalapatis <emil@etsalapatis.com>
Subject: [PATCH bpf-next 0/2] kallsyms: Speed up BPF kallsyms dumps
Date: Wed,  9 Dec 2026 21:06:51 +0000
Message-ID: <20261209210653.7460-1-emil@etsalapatis.com>
X-Mailer: git-send-email 2.54.1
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

Dumping all BPF symbols during a kallsym dump is quadratic on the
number of BPF symbols currently generated by the JIT. For machines
with a large numbers of loaded BPF programs, this leads to long
kallsyms read times.

Modify the traversal of BPF JIT symbols to be O(nlogn). The dump
time is currently quadratic because we linearly scan existing symbol
IDs on every iteration, one scan per symbol. Replace the scan with
a lookup on the already existing symbol tree (ordered by symbol
address). On each iteration do a lookup in the tree to find the
next smallest available address instead.

On a VM, this patch cuts down the time to iterate over 10K symbols
from 378ms to 9ms. Iterating over 50K BPF symbols goes from 22s to
28ms.

Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>

Emil Tsalapatis (2):
  rbtree_latch: Add lower-bound lookup
  bpf: Speed up kallsyms dumps

 include/linux/filter.h       | 20 ++++++++++---
 include/linux/rbtree_latch.h | 43 +++++++++++++++++++++++-----
 kernel/bpf/core.c            | 55 ++++++++++++++++++++++++++++--------
 kernel/kallsyms.c            |  9 +++---
 4 files changed, 101 insertions(+), 26 deletions(-)

-- 
2.54.1

