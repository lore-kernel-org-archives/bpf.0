Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423176;
	b=vHAreWeTJsIOGu7ecxbHETItvvmCQ280aO4pkPi5n72yAPJmX/wXQgd1TYP7bFRA9um2
	 y882OnXIjBGTIqIxEL0D53FER1yn3XHh2C3bqrAB9bHqkwk0wJYzz0d2Ue0sJEbdq5nXX
	 DMzQzKxpyJmdqjGbHzOQn4BdxnrAPqmus2eLCvAJCnRZSmTnIL2v1CM7FLp5MbGARHmzE
	 2jE/8A7/rtxOeHpJ9csH4u8AiM8NDNSFwmmNm0Q+8P13zYKS7Pk4OeS6Nh7Y1CLWuKxQo
	 WTR9WlKoJmR2nlnyCk5TspNvlEUAhsCsdNgTtyKCp8DxeOy4kFDyPXIZ1Iidc0pSG4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
	b=T0cdfg/oqd5RkvRJ6gjYTYpuBC+DFeKwFtHE2ot9wnKJ5EDtSK9YaH7cm2zCStOat8u1
	 tQojWbLShZ6w4RpdqehlPet8gDAkI9h2sz2G+t+BS430A3FBhqLLHeIBZ9ngJ8AKNWwoK
	 rWGyzxqq+PMhAmbhAzc14wd1sEg+8yUYEWKVin9/iftOmTc6gxQklQExT0wHJYD9KSr5Z
	 j7xR8UYi40pWkPMtaw5ABOeepdI7YZb9QYeYF+VqyQ2USjb8vHpWeu9BmDZFVAi0wTVQL
	 SyRBvfvGuzUOgKO8VdyQZlHqAsRHzr+l7NPMiGCpwKCh8dx5+wCBdtv6OSCXH1he43w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6yB7lP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4057606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 22:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4057606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6yB7lP2
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so1227a12.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 14:26:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423174; cv=none;
        d=google.com; s=arc-20260327;
        b=qjSZTQuDOEwYm5jBLaHuaTYBUT4zWugauQDpZzHfSbIUmO/+8VEqp6nE8O9wrGO25x
         KFECosBTRIqTdgN8CwDkrxUfwbrxCSctrMIByiA7XbpERHzWDY6vOkUYuJky4owNQTED
         cLsQTOOAY4TxTQTnmfjfSppffcQjEV2nTXwyb5Qj7/PKwcgz/71dbpHSg8geILzPqOB1
         Zgot79x5dX6yJZJmQFUaPiIUOYY7Mhm9lOHPHXkjpPmcW1rMKckJkcgUq/urZRWr9PZ+
         o1NzC6yUykNsv6IRRT79eijXP3/O5APMm58Ex5JMXSFDmxEZyZLZMMUjvzAkQYsCcFWJ
         ExXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        fh=DyI5vfMu7sBMFpyCp7JY91Nr9xw49mV4jIUaDD6Xg8o=;
        b=dfzREwgrTK267M0wvP+EqaPsZDFUJ9gHVOnrSI9ln20gml3XjMQAoJDePPr8pvg0X6
         bQqzqgjmFUxROlhkSD7n5uRPkRMp4IG5X6SRp7u+59J0AkpccY+jSmOlhgOEchVQxXjk
         FUukmm7GMMEsLeixG5fSoZKXSLQObvQEPdqW2TXnUGTVSMpg0k6pczkH38SyoCeyZ50h
         o6BntWPSBYP+epYwgez/uDQC+p77BkYO44lffgvFEHLpsR4t4+wdGaGabwcg+sbTRNW8
         0FIwlCnxMZfw9FPTb0T3KUvx2iWNXo6qBnTrlLrRjo6mm+9o/C/AQHjyGDLV0wtGQJdN
         Qnjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423174; x=1797027974; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        b=H6yB7lP2Ls1PqijB95jKPLsqg7lo1G33c6CIEUDqQV7jga5qGrOUhgsmgF6eVFeg0j
         3Lg+/2+QeF0zZp4bAH8vO/OagOsB6ZXFCSGQNrZ6lI/5hImdJeZVmSjNo8WVzWZP36tB
         aBGMZRXtPA7mWHmJm50itR/wCiShT8bhL67ggYOkig/sYAnOc2hjc4DxI5BIQaRp2s8o
         llO5eQBLBFN861mA5clpL79pLiMQ28GZ0Qg9YhTa/lORP/Rkp2m3Mx2GYwh8ln3lKkms
         ZweLI51vciv8mREN39GWHnBkG2NovBX6MDZx0BhTKUOTm62zucjufCWsK19tjoTkltBx
         /adQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423174; x=1797027974;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        b=dt2+za7Eb7Ej7hW2KQ5vgpAO2HCR6qcBKvLnwLkmr8ltEwhKt5qz327MX0NiFCvqZU
         h4yYRbh8Cbxr0BXgCdZYoK/LSSWV7E/vnTBoX0Ar2+vwuds0pCQm50KSRwI2xNui+pNt
         nTNlOztL14vsbPCvOOMjBsL5sWa5LrsT2I+2zfqMxy8HRTnDzYoJ9EDuBc+03W4bSxoH
         GfkvTDjAWsHEtxnYBktP/gTu1r7VwKNObCC3LX+N078vthSxWiZ6u2zbm4uU/GwuHQSK
         w/oqx1uunjIKy+DdjxF26uRnbCnMBSKd2RDy4FpxwvE4LAHHGMV3KVbOi4SpAjQyezfj
         7gYw==
X-Forwarded-Encrypted: i=1; AL+hErGtvZyeD7AlMc9HrPekc6/tUrh3HBLrZ7/kJyCId9V9q7w4ixll2gcaX3lrPxafBqZZh0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdML7BxXx1jys6hTuP0WV2Fxk76WDaeV4Yh5cLWNXItZQCiO7m
	fImx7mguzH85y7A5IRLU7i6SHyPtLKG0feH30dtFaoi58ZRSJs0h9rME+sq+0ihHmUYjUoXhCzL
	4FaoH8KhOqx6GLGbXeNiqebjh+2lBkxNpGcvJjGzy
X-Gm-Gg: AZFdTZe2gta1PYe+ltzE218r3iRho+6HFWXI+fVsCRrVjbP8+wFhN470HBDw3Lv8oaz
	pM5/q+OWojlaJcsuGVhXQ2g3E2WoY4IhbbsvOuxO1MT6iJ9nuWObRbTVckbBhGqmwznU9lEnW4q
	vx2BVgEz7zrgtH9lUFtPRLenIbVuxYbaQyTCAikt78K6oIcOEDchrci3i7OjWgoHdtf71IUh5aE
	k/shgOs8ubWDbub6xIDc5LcOQ99DBPw3AY3Z2E4lOpbCGAafaZqIHzrCwKw+lV1GfHNR4b+cXgc
	/V9mjayJaZt2zIKgjiNHoVUWIOX4599W/EZGRLraX7nadZ4R0J8pGCAOLKBD3eImkRVxiGXu0Bw
	NMrOpRzX8396JbomhDV6qCrXeix3UasPyTNk+yg==
X-Received: by 2002:a05:6402:c506:10b0:6aa:128c:36ad with SMTP id
 4fb4d7f45d1cf-6bcd92d3adbmr8246a12.10.1796423173633; Fri, 04 Dec 2026
 14:26:13 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
 <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
In-Reply-To: <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:26:01 -0800
X-Gm-Features: Aa3M54oW9kFQ4NaFSDG4YXU6iYWU02UVyUEJ8Fkwm6TqqC330kSKcRayojLJ7HQ
Message-ID: <CAGWr4cQx8PZ=MJ42OMvTBVKQ+3YkrmW9+22eEX36OZ_gR0JzjQ@mail.gmail.com>
Subject: Re: [PATCH net 06/10] tcp: reject unreadable skbs on TCP-MD5 and TCP-AO
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026 at 10:46 AM Mina Almasry <almasrymina@google.com> wrote:
>
> This patch is too complicated for human review for me tbh. I would say
> drop it and post it by itself in its own patch (or even series, yikes
> this is complicated).

Fair point. I'll drop this patch (and its devmem.py selftest in
10/10) from v2 and revisit TCP-MD5/TCP-AO separately, addressing the
sk_stream_wait_memory() TOCTOU, SO_BINDTODEVICE, and
tcp_clone_payload() issues you flagged.
