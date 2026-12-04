Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398671;
	b=UgEUwtFB9D1QyVaHopdbxjMLjleVDB/Xh9l4f07JDOAinoNQyLanVR/qP/5MuEBL1GA6
	 dV+VN9zwrqbCU0ZGdb5oLjuh0pwpWBvaDdPuSKc2zk4SvzdJ2NehwYxRDJFMzVKO/bLaO
	 R5SuMa+ygnxHT4z+mj5Z53H2XkSiaEzSHfmggcUmqHOpRcS1qqV4VIsdKTskC5zGyqxrU
	 n9nq1UFD5HBvBrTLDPIHr8KVVWwTmbCak+HghDeJySae2am4ee+5GNbXXQwN8lh5MIlEP
	 An2ng7F31OUyIohmUzziQ8OtvbMMq5r3NDzwo52pce65dtvg2i5wQEMYFx1t4zBpKjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398671;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fil8s+9NUvq2gzr73ConQZ18hWseLTSFJOgR4KGbBLQ=;
	b=Z6BCulbPxDtFSGQc4PCv94EIRADr4UTCHbdbWT9ryC2siVrPXyGIVL5eRLKPRBGqbeFk
	 1Z+ps6s3ecfhGlywJKHazn/dv5dK/GEjhpjWx6mt912uQ7+nkff71mc1u1KKN/sQZ7MFE
	 KuYVzl3kphYttpdHJCeIp9bWZwiCxqr4tsIz7hyKjRWcU7/mOeYBGQYMEp2BTjEaxn6vU
	 Hb946kH3h3CBCFaFB6wBGF0hB9AS7KpmbAYToILn8E9teO77/pE45VoPxNZyYHqHvhUTF
	 vgzwZaA6EoLXVOt8SLhP9FpKfcSQvBHh0ji338yWhg9TxOMPv9Osr5KkcbaLUOb7siA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azGg9eFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FF5606A322;
	Fri,  4 Dec 2026 15:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azGg9eFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 967AE1F000CE;
	Fri,  4 Dec 2026 15:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398671;
	bh=fil8s+9NUvq2gzr73ConQZ18hWseLTSFJOgR4KGbBLQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=azGg9eFV9xax5oubUfiD4wMqMtS8IvluwSmrFI8Xutv8pydLPmVuwEzl+Yt0IqShq
	 AR+vQdVYFzOnUr2dEwcPVMaCdaqoALsL6w8pEtbO/RwC/p+YDI3be+/vNoETZrr96Q
	 +UgexpZdiAY/IOyiiAtFdcYCNZP08mi2F/q0afoEHvemBiOXJMXX9mApT4I18qPaI1
	 9yDHXlTt0y6Ky2Fvozv3E7kj0Azx/JzD0n3QSXV9g+WY+gAFLi5+X4gO0ZqpKBsXQb
	 o55thEAfjDg4Yj/TaYPFrhhYiiWERnI0s+cMBV80liCLKEdmyLAVhfF/7KGrKKiNrw
	 z7m9SPNCGXQnQ==
Message-ID: <0decb7ce-f359-4d77-9baa-0d9c8f5f6154@kernel.org>
Date: Fri, 4 Dec 2026 16:37:44 +0100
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
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Frederick Lawler <fred@cloudflare.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Michal Kubiak
 <michal.kubiak@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, stable@vger.kernel.org
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
 <axLapClCVubkBxg4@boxer>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <axLapClCVubkBxg4@boxer>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/26 16:22, Maciej Fijalkowski wrote:
> On Wed, Dec 02, 2026 at 05:01:46PM -0600, Frederick Lawler wrote:
>> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
>> NULL when it cannot allocate an skb head. ICE currently clears
>> xdp->data before checking for that failure, then passes the buffer to
>> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
>> find and recycle the page-pool buffer, so the NULL pointer can cause
>> a page fault instead.
>>
>> Leave xdp->data intact on the failure path so the helper can recycle
>> the buffer; it clears the pointer afterward. On success, clear the
>> pointer only after the skb has taken ownership of the buffer.
>>
>> Observed on a real machine. Patch not yet tested on a real machine.
> 
> Hi Frederick,
> what stopped you from testing?
> 

This have been backported to CF kernels and is currently rolling to 
production.  I guess at the time of writing this was true.


> Besides, nice finding!
> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

Acked-by: Jesper Dangaard Brouer <hawk@kernel.org>

--Jesper
