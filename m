Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045507;
	b=w4lxOyq/i3VMtv0Ts5iRbSnE6aLU+DnkCdkJxLVCiv0NRqeelcA8xyGR13mZcZq12fi1
	 8UjjuTHAj0ZRYAnPfG3xisOKufaH+fYXfWJRAE4AZxP15AEH/WO/nOWzxdYAwcNONjVx9
	 c0RarHHz5tXuuoRgaVu8mAKjLFa2Aj4nb8MHL+TNpmvltvGD9y9V+tpZxpaSbaV+Nq3Zp
	 Oh9oXEZI5Q6htt4LEGx0txqTrSysrHt+xrbfWGpsaj9rbTuinUJ08VT8seYgsDxccPIpJ
	 MrfNjc6qt9Bf5Nd3y/v/rqTCUGcrPgoVE5+VjyKEtCgn9ZqCzKCokI7b8kN7HpOcV1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045507;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=aCdU/mrKPoZuc+xJK996n7XRhSFjDDdHlaMfB4xiloA=;
	b=dHD1VYqPlqmYLEpVbFQtnmh3H9r7aRWQk/UdRwlOU6WvQEpsbX1JrPcyoZ4BFyRS55h4
	 SwZvpV5Cx29cJPZHNsA8dqi8SnIuFcDGdVBFONl851vDoGPaa/xsC5dSzvXVnnZp9isxP
	 usKamfNsFoxnparhQZYwgbTuGKtbVuzBiuF6X0kc7H9tFnYLmUvFBd7sxkDIpcepGX2IB
	 PToBijIXbHeXSZcN7KPVy5J46odm1RfykGq5auiQXYfv02EtjQRkBo9BJi69wp52znOIW
	 bzvVWt669v1kj9fnGUBanB9JWBDtzznRsNEcsqbpn/y1DfRZ42ND0kOMD8cD+oj1Cqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dMZBlW4n;
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B288F606A334;
	Mon, 30 Nov 2026 13:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B288F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dMZBlW4n
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jdQ0R5KkJzLlnB;
	Mon, 30 Nov 2026 14:31:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796045495;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aCdU/mrKPoZuc+xJK996n7XRhSFjDDdHlaMfB4xiloA=;
	b=dMZBlW4n2r1wjzjGvLABGsV5qhBBpbv8oVYnOhTy9R1bxAj+gv9bShpfeIIAGnpsIVgoQh
	d6jCd9+AXQvXTxjLCnAed32Aumjf08AzsUi/ETESq5H6bN6rIc3pbe0yW1HZkcsZtDp83p
	bNyLhF74ypDHZ++m4I5b7XmJ3khZf8aS9Fau9jFTxHx0Bm3BHLKnY93rwwe3ay4nBk93Op
	QYGv8oW7Q5U72BqTc39ArONchTz7vr5Yr1yOxQk+IWO9EAp+hr9V44LVUYsonqCt3ctzIl
	eqRz+UqFPfdEynKgUCIQruvG2zRiH2zQ9Txh6k/vv0M3x8NCuxHNZlP/o4WuVQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
Message-ID: <5467d7a7-5415-41c8-81c3-d7c948f5adb3@mandelbit.com>
Date: Mon, 30 Nov 2026 14:31:31 +0100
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
Subject: Re: [PATCH net v5 0/6] igb: fix runtime PM resume issues
To: Janis Edvarts Lacis <janislacis06@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Joe Damato <joe@dama.to>,
 Sven Auhagen <sven.auhagen@voleatech.de>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org
References: <20261124235723.1135808-1-antonio@mandelbit.com>
 <5k4igk5etdbmaweimm5ams44kwe3vzcqjmnck6a2w2iyhsfsvd@ianca2g23kva>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <5k4igk5etdbmaweimm5ams44kwe3vzcqjmnck6a2w2iyhsfsvd@ianca2g23kva>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jdQ0R5KkJzLlnB

Hi,

On 28/11/2026 14:32, Janis Edvarts Lacis wrote:
> Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>

Thanks a lot for the review, Janis.

However, it seems that sashiko-kung-foo has identified some 
non-negligible corner cases which may be better fixing (especially on 
patch 5).

I'll check them all out and spin v6.

Regards,

-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

