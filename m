Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662490;
	b=1oPPz4rp4p2/6qyBEVWoUSe72/zpThHuQ5xwUOo/UlbLcbMI+xcefgxaN55sj5/qzNjD
	 67BnbJ8TipEELrKTfy7X1nNGgPyrQfNuD0EUXVcsOSyU+VQtBf45NU0jgWVuuGoggwl13
	 n2a0PyASo7cbjSuvOwsnG5/CdfrTRAT5t5+1tRXLHZeOAWpqdabSvMQCSMZQZIQkH5PQf
	 w0z9gW3lBBP7YoCSYB74lHAdx9z5VJotXPXLoZ90NysT6u9lV4pxUP2H6w/SlV8O8zMZN
	 94VzOOGWv7i+W48yGLDWbtIw8aslZcaf97jPE1eyTV0KW0We80osKdnVldO6swJyzhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
	b=Ff23T4DpNfnJ8AQo7zaIugx7ON3SiWSsKi1z88SMlYVvrmR2+JQwBnuSQELhX8s7HgKm
	 kxO1ylvbSlyqd1nM4Gm3R3tPFpU6eXGqX2057u1P/MMlVoFleu9NlQ2DaX7sTAMeBtaZ2
	 tyulz6Zy9YBuvYaY8O8YPxhMWnKC/vIbQzkpbknMgjKhKl3kkiLfLj2lP/2Jd5JISAqr7
	 dcfQmhF/2pcKzZlqUgRK4id/o8fiI8B4gQMsGw2Rh47i/95oCPqyGJIRn4LelTeBKAQqa
	 LVME//q44L8pvAxYn4C08i++MoO+0fJWHB0quF2t8RiGw8S7hZa8OfJDGm9aFuaBjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHY65QWU;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6EE606A336
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 06:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6EE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHY65QWU
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1c5dd24fcso677615e0c.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662489; x=1798267289; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
        b=sHY65QWUXRHM6rCigv0LNU2feXZ2M1Y8z91j16Sv/AdVGmc2CUDRy9kwMfluBpOag5
         ypGLWMnwB7TBlMPNMIXSMKxjp8Z+qil0B/LbLa7/41pG1e3bvgeui8fYpT4RLsgGEFWU
         EzezaQU0M2r6w2IrvRBGNks8Z12f73WbL40ydoC/upA+Sj7szGxPo2KgeqlmmcgTSuis
         bHuXk+OROel7zfMNI9pHpPqGYpDlLo8pcYkCL03KqVgignyzBXgU4exOGmcO0UrSDodw
         4QQzIFT/nTU/Q7ZF6LZqoFkA27+OGhM8td31VQ8fCZ1wBuuDX5zcNHz3KSEkcClt47cG
         STmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662489; x=1798267289;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
        b=MzmJ+chpF3XsSFyvgWGDysT7vcZ+XRiyaJy0m8vr4XPRMFTFXvieYCVAIsMFxKwqHY
         pb7YIHzV4IkYqkMtrG92zeCQy1O31kCO/KBQkCOJK/7fq7LdFxeosZkiW/GyEJ+J+QC7
         WWH7SzJnu8vU0DpfAs91Y641mkQjwThfEfAIYVl2gAWyBvNT3L5+e9eDJB4PCfDs9c1Z
         afj+PgoQOHmUDhpcuNAWqG7h1bS0OHs4WzFUFe/gADntGUhex4HFyJXV0t+YlBqwOAb/
         BxxFRIt2mzYQnY8TB5S0APPkjP1JjTOMsa0WR1j4OwC29a/PjxVtju3ksSeF26lKmvVy
         n7Ug==
X-Forwarded-Encrypted: i=1; AL+hErFDSIcx7NbMBQ5qw2peTGgbMMVlz/8tTCY3bGxZognpjE8PRab9xmvc7cEYTg2KZOm36TQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE4wZ48uHWT2XcKnKpnxAQ+y3G1wp9akuwGNTmhPcLLiaqPlGX
	aZKUi7hQOHB/w6i0PYq42K/3ryNSFc/HF1tD6by+S4BAZxwkzk5PTAnZ
X-Gm-Gg: AZFdTZeuzdfDo5LKxOH8JD0adORM7SutM0acOJYJJwgAzR5G4BIPWME5MOdz8Sa0T0q
	xglFdQf+3HmkxeNl2pT49n3qr++Cicruqn6JhfLAnf1abNpSymRBa2alTXBbPoAAdr1egXurqYY
	7VYIMgzAE580O1YmuNjpHztcmabQCBtrbewEP5XaXDjowuQHMP8eZq+po0WWh5IOWAf9YULHLXC
	bhp0iPdqFgFuSo/n+gL8qnNB0JzsXESLLgKaz9WybLYQo1RcH+J61RhUuZmasRt/GlLnfmIOw+U
	wC68cPTDuCA7Ux/b2CwflfdJJpM6lE0J7l46fuinOH2v2bU5rUTESn09CIKalwXfvIF+I45xXMG
	JWmt/2gsMVmN9riNd+6GlR5yrplHspPTMqBmqcsyKpYRAGBfiAKzVKh25R1HLXRHiHcEAYi2iP+
	leYuscmr1iDWVr/NjI8LdQ20Snm7009GtmC1tz7C9JRCXVSDermff/u8vE45ABg4m3O4b8BQxdq
	7w/Wuyr/UHi/7ZzEvf5LwMrL5E9JI3Jh1X0y0vhxpUHWIfl1Cdn0mWAEAuQjexOXmJDes0R7sR1
	pGZeoX5eKoUKUOXaftG+QisROp80WwBLmZjW31CClmyUd935f30GT8q23su2h4Fz28OOFhGVVKN
	9JM8Hbzq2dezdBJ4RrkmHD1AjRX2Rs4LS3JSHMtp7ESDBQ15RKbFF5OldsA3MNBFCE6TSOB8snq
	YJ
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr256580e0c.5.1797662488928;
        Fri, 18 Dec 2026 22:41:28 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm229083e0c.6.2026.12.18.22.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:41:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:41:26 -0800
Message-Id: <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
Subject: Re: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low
 protection requests
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Hui Zhu" <hui.zhu@linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "John Fastabend" <john.fastabend@gmail.com>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Shuah Khan" <shuah@kernel.org>, <davem@davemloft.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "KP Singh" <kpsingh@kernel.org>, "Tao Chen"
 <chen.dylane@linux.dev>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Leon
 Hwang" <leon.hwang@linux.dev>, "Anton Protopopov"
 <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>,
 "Rong Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Nathan Chancellor" <nathan@kernel.org>, "Kees Cook" <kees@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>,
 <mkoutny@suse.com>, "Jan Hendrik Farr" <kernel@jfarr.cc>, "Christian
 Brauner" <brauner@kernel.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Brian Gerst" <brgerst@gmail.com>, "Masahiro Yamada"
 <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon"
 <paul.chaignon@gmail.com>, "Lance Yang" <lance.yang@linux.dev>, "Jiayuan
 Chen" <jiayuan.chen@linux.dev>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry Song"
 <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>,
 <cgroups@vger.kernel.org>, <linux-mm@kvack.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <cover.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 17, 2026 at 02:55 PM Hui Zhu <hui.zhu@linux.dev> wrote:
> arm that claims something userspace cannot do.  The workload places a
> victim A (32M file re-read on a 500ms pace, hooks attached), a filler B
> (112M of file cache rewritten continuously) and a one-shot 64M anon burst
> C under T (memory.max=160M, memory.low=64M, swap off); the metric is A's
> pgsteal over a 30s window.  On QEMU 8 GiB, no swap, psi=1, kernel

No. This workload doesn't need bpf or an agent. One write is enough:

  echo max > T/A/memory.low

Then reclaim skips A as long as B has pages to reclaim:

  shrink_node_memcgs(T)
    mem_cgroup_calculate_protection(T, A)   elow = max
    mem_cgroup_below_low(T, A)              elow >= usage, skip A

The prog gets the same skip, but only after A loses pages.
That wait can help only B and C. The cover shows no gain for them.

Tejun asked for a realistic case that user space can't handle:
https://lore.kernel.org/all/5572f45165fa3ec7d16e1d17eb2c3fb6@kernel.org/
Pls don't respin without a workload where the prog beats a static
memory.low.

> Patches 1-3 are Shakeel Butt's base [3], included so the series stands
> alone.  Patch 4 adds a prog_tests harness for the lock-holder sample.

Shakeel's newer RFC removes the call that high_policy() defers:
https://lore.kernel.org/all/20261122024737.2741569-7-shakeel.butt@linux.dev/
Then patch 2 has nothing to hook.

pw-bot: cr
