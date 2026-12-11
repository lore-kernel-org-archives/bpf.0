Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026417;
	b=QGG3GOKqYcM5rhwhhu1zcBuG9nf1WbMUG+DQa+34WSl3gMw+lhp0KYTJRoSwLOMu563P
	 JmhrR+yqySlRCE07eQG2HOuWKbZjrnEc0aj0lHF0XFIIke3R/Zd+UbS9xsIpzJixUOGKS
	 0e1x3a2xTJZtm45XJzGJweG7LTiioK3nBxyQvw3mvjKthDtyzElG0HrT2n5PE9EW5vK0S
	 QLi8d/yxKjhVJQKr2CBmPHSg6wLfjif9Kcw7K9WzDwQPYUJHlPFGS2tFdafay2mnoEzwg
	 Pd4wu1vb37HgvGFOonOS0htoWzd3V7mdNupZNGKbdwdCS8xQ0VvEo3lZplw3dJPGUjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E9C3WNgiF4skAeIh7uheB/fQVPznVhTLfq4qRy3S9hQ=;
	b=w8oNzWQPeZsG5onptnxZQlrtGdJbUXZQsT7DKRkJ8UWYfX1Vhhil6Lt/I/uBPY7814SV
	 JRk8Le2azqIpq2QwvjxL2LKA34vbuU92l4rZVZuNRM4DIm/qR+Zx83eEbp1338G61kfaO
	 8HVyybvXTjXA0R4A1a5JQFGMyOjLgLpsu9wy7rV1aPBDuKq9KwpraVyGk6PfXQWAK42Yg
	 THGOuvOxh92SUWtbtVUjmfaQ6PEFizQ1NANHDqoASjuUeobLPGwxSnuAiLpK5QgqjOog6
	 f6acSKR8chRFafoA1Ewr7V4qBFJyCcPJ7MCduyiJvT5WCM/cxgBOyrnEVsqt1gBCryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="K1ZK/VMw";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7557F606A327
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 22:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7557F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K1ZK/VMw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso10888085e9.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797026416; x=1797631216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9C3WNgiF4skAeIh7uheB/fQVPznVhTLfq4qRy3S9hQ=;
        b=K1ZK/VMw68jKxALoT9FYlfqQBfCyjsvKxtyw1mCKK4OJik3P1cCwpuhTaP+ZScA7+/
         XHjxf0Mq8PD22YECwCZzaoJzxpNb1sb5C8u988VqLY30njxRWAFWo58IT2b4jYplETPc
         fcLA/A30BRfyonOdvcj6oS0PsOVwzamIHumk7Fe57aRrhykoPKEf0H5NRtZZlh3dm+IA
         yD7CNgT/FALvFk2JdcjbJ8/S0/umoZp09F4ZdN4BqcyyB1KM/T0Hk7PVgqv91lCMWd0p
         dqIv+B9xMQ7b3zSmWnD/5Rzbvt018faT2+6O9RODjg7GeI+WwiQ0nNqw6N+00/FQNuRt
         9CgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026416; x=1797631216;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9C3WNgiF4skAeIh7uheB/fQVPznVhTLfq4qRy3S9hQ=;
        b=Gej0xzZYueqpGedetIeNCeL/NQYoto3O/uQ/6S8I8Ypat2pXy29tWDPe0ZbJQa2j1a
         Jtnoo7Ns0LEpxRG2jlqcy4vNjZgwU4FmSPNvoY7agjusLQq7ihIWJTn0lxcWFCY5QGPn
         OgWzCRG6iLzf39WRVvfqXtjemCX56YVTziOKiB57vGvCrf4AuymxZNQK8nWtXvGeqN80
         1jHZjrUQd9LIcgUMoUQrI7HRKflSG+I+h53ArNbtXCGH520Olecb1nh0Bpa7tRNUBJEi
         QyLCoZvmlBLEUxTZJqJDy+gfenR+E4X3OiOXkY0cr7UMnzQqzpaVilWUDgUkUNZnl+C7
         dlkQ==
X-Forwarded-Encrypted: i=1; AL+hErHlF1Pl7CfFR0674aQMRsxOXO/xOqUlCO95CxihAXSFY76dEU4RWP1LUlaxFzUWJ398Zvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/97nBFOCCDDkhqxvyjEByfsox+us5xxG3MYFUsBOwd4oxnmZcu
	0xpEDobZQsVMHn7wJgkjN3LH6A+sHxQtUmU1/s98o40+YRDyWSEvi29B+zHDMO7mdac=
X-Gm-Gg: AZFdTZfaofZKvZFrCrJGsOiOgWWcwQ77kTCc7mHzFl70FYcHVZwqDqqXNgTpDNV7CXp
	8Qhmr2PkC+vQoOel2f7WG4B0/034Je83rnCi9zaIiH/0Ze0mQ/XfLc9WlAoyo1yqwXhpXS9C2DZ
	0KJl3jI8fN3F4YX66OZ4zlQaWqE/eBjxxLfkOy1tb2hX+2fZqBsSZOhCilQi0gnB0a1hDIJvYc5
	PMALwUKWXWduBR+yvSBpD38FbyhDHG/a5NS1qotVa6ddlxPeuC4Dnj5r2GjySLGcRkxCZVSiRfn
	dcOxRK5ZnsSDBlayQavPFcwZt9jzcAfcMNtEayURXg7OQqv5ZK7NKUqLTrxhR+iHbloCOr94dA6
	fay000VRC8nADOEq/I2i5f+BTSCBuqK2AiW74N+P4uDfjNMFMWxbjtNk+9top1KQ2Tmwi8MLxJx
	P3zSE5AQDR09guh/yjR2P9KPsstc9qOZM2+RolPQkX11LOhu5rqWO6MBbuTlautRjs3QcEK+iC0
	HAP9t0Dbnc9UYaNuuOS16i8VNeZ0BKAfx379AxkQWWt8k5KrDrN53KnHwV+sg1Bx88G9Oi3CRIH
	+mCG8tQpAkx8fxR7TO6ZzoNlmYD75spnp+aQVrk8aM3yjUHwLL8eVuIRgoY=
X-Received: by 2002:a05:600c:4e48:b0:4bc:2b0c:822 with SMTP id 5b1f17b1804b1-4bc30cfbc3emr25099625e9.17.1797026415263;
        Fri, 11 Dec 2026 14:00:15 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm63859055e9.1.2026.12.11.14.00.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 14:00:14 -0800 (PST)
Message-ID: <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
Date: Sat, 12 Dec 2026 00:00:10 +0200
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 23:14, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> A later patch installs a wrapper program in the driver or in
>> dev->xdp_prog, while the legacy program stays in dev->xdp_state. Use
> 
> This conflicts with Jakub's
> commit f564749b3b26 ("net: record XDP programs propagated to lower devices")
> in net-next. There netif_xdp_propagate() does this for a bond slave:
> 
>    dev_xdp_set_prog(dev, XDP_MODE_DRV, bpf->prog);
> 
> So the wrapper of the bond becomes the legacy prog of the slave.
> The query in patch 10 will report it with prog ID 0.
> 
> Also dev_xdp_attach() in net-next refuses generic XDP on non-Ethernet
> devices.

Thanks, both are in net-next but not yet in bpf next which this is
based on. I'll rebase on top of them. The lower will register the
shared wrapper entry in the dispatcher and won't report a propagated
wrapper as a legacy prog and the eth check moves into dev_xdp_validate
so multi links get it too.
