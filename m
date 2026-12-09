Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849035;
	b=j24Z9DoHLyXJUA+dFh40QT40OfSZEdzXlAYXyorHCk0VOghyBBrGpYm5f4fGtf0Bc5VY
	 EWSfZdzBatluwvHKjtbrfcuXFwc0cUJNrkuVvcD3xc090NYcN/0aaOO6uXLyLRVc/mLMg
	 MH0raqR7j5JS+9+zbeG0RQ4Iqc04/nS51yz0T/PvZK//UbSwNOkyHpowmvyMafGbSjfA+
	 qhwI8zrybTCntJBgpjsxYVSO++61zjgq3mdVEqderwQjGTTM5tJh7XExed0Yaf21UDH5H
	 Yn/XEGOGnGiAG4bPKjLmpGvhqWUTOO8ZgHXMwnZQ4yHt6nGMOKIEin0jxrkeVggrk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849035;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=7nYDIqenWS2/sUWcUfl4YCGuAIiCzbpkumT8ZYXkyWo=;
	b=UXfiBXmpAI/q7nFe4agFw6eTYJPgpiUksog/kDSBKuAHXz0xwQIo4bl1Ibc/RmzuAqV7
	 FOZQQs7aqg+SQx1ZzA9gK5Ee7t3CTVAPj3S6xNIjzWuRx4FmupZ7huY3f1sLetKE2IrlM
	 lFZi4NWRIy7MYsAdF3Fo7AbfKSPIiZWhfE1nLS+4dRwEJp2IOXW/qBryqi4KvD3/YKgpu
	 qr/Nwle5KF68TWrm0KoRuXllt5dIdaj6RMU+ctuA86LK+H4BJW23ylrgeZRYp9j/pQdH7
	 Qq77Wo+LOVqjyO5iwqhNhDN0Bf52vIXUjGlD8Z1lio7OuTe2RZQdsUc+xbJO/cnOS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGAFPD0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251F3606A327
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGAFPD0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9FB21F00A06
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849034;
	bh=7nYDIqenWS2/sUWcUfl4YCGuAIiCzbpkumT8ZYXkyWo=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TGAFPD0FXtXUgXGN8bX8KerFbVaF29FEgaaRSxbyJ1LYD18tbmm4tYzF4njUlWryk
	 U490WnTMYArdZFXEj3ynru3Upor/VnwLJ+uq9hRzygjH9EtGb8UwJC7kgcChqYSaDQ
	 No98NYKBsYNvYWlmZi3uo9ITn/ciobJpe81wahMXLutRWk0gmz3cqHAR7x3EWJ03Bi
	 s7gZ1/WH6d1QvlPTSbMkjYvav4bZy/p49GQbVGCR04c7nQKhJYc//qp3GZpwcM9cb8
	 C5zrgAJzCJ8uzJzs1NBBoejlb6lVC0aKHAoiILdbM6Em3uDaOcForti/GP2BVehGXZ
	 CnhCDPbHW4zIg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id E9520780043;
	Wed,  9 Dec 2026 15:43:53 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 15:43:53 -0500
X-ME-Sender: <xms:ib0Za7kMkBKNErNsRiKPCkZXcoksbTZzFcsJ4SgVWStpqsCUxJZK5w>
    <xme:ib0Za5p03laL9ktlhkS2k_2sfDTdAG9TNCxA79WlI9KxW5umJBioCKCsGgs2Nezt_
    Jiwjn4kxdEXPpsGu-H691VHTOpw3GJLTM4ZDLT_2PAtboI7WzGxf74-AA>
X-ME-Proxy-Cause: dmFkZTFwDvz4vrRk4LUbBNktqqvH/ZjO6/xseSxGxntVRPFT6jnGrupsbMDB9JVwn49UkB
    wqTqYyhtqKcf+M9EFevL18OjjIvxdHwPn+cW/q2Jt0M0U8+ny/gzA7l8bD14h5ysRgBLAC
    cqdLreUBIcDz2nA3eBlZKVBROnt7zQ0EW5O3Ie3o7UI5usyqjS4PcV2j7xEvVY6QUvmrfO
    hOFPNW3IS6/3CxgAFDQGi4haZon3IHft3boytgBcCBSZ1HX9jplxig1wsqPKy7LXKO+msj
    97N7Nhuy1lR9oVb6K+QrwuVQY4KCz9otyX5Uceu+0WDV/0kBx72Xpcko3jUmxAoDQp+3Jr
    F6Fi4xpGYg6oRxQmQRuz99yzrH/sl3Gg7cNYihT7AELmhPiuIOIae8AQglF7oH84z5ONBg
    XxelJadDBWx4oVEODsrRTg5a3sOo7MtRXC7sMVXOfgmMsV18exdWYyvO0ai9ASo4Lp4clh
    6JLbuxCj53jwaKqNvhKmkH/193Q8UcXMwKo3IvgwZbwy2ngDvvpv2zoX11H71YzB1HNKQC
    dWiiBGDDEMYgO1gX2NzS9oG0T+S1xQsYtjb8BkS811kEnfrBPFIcW09eXurgzLcwFqNViH
    YdUvhiaGEdph8cwZR7S1P3XaRMsHNW9bxo+tBfKkVDzPr2inabcgnwvZdT7Q
X-ME-Proxy: <xmx:ib0Za462wV0fK7K2194VFYczc905fz9NMNSn6vEpij0S15kyPao_nw>
    <xmx:ib0Za9mP11u9G1gKhXNUREFZHIePahqyk5IIJ8JkkPTcu-p3XjI1AQ>
    <xmx:ib0ZaxSQ1NjdEzt50VgOrYX379rEFqZ-yN6rz1-FboCd4UNvLQHMgg>
    <xmx:ib0Za0HAUFqmfcDNZNgULAFjzYcz4Tbxj2eJq8KXw0xsRdRWJp3DWA>
    <xmx:ib0Za-EQfgFhWnR-l0735AZ41BshaLKHYaDstBNgd5rDyKBXn3Ycup_H>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id AC4EAF60088; Wed,  9 Dec 2026 15:43:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ARGbHQpDctHN
Date: Wed, 09 Dec 2026 15:43:33 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Message-Id: <1796848784.1.25931.0@kernel.org>
In-Reply-To: <sashiko-outbox-259578@kernel.org>
References: <20261208213303.15984-1-mason@kernel.org>
 <20261208213303.15984-2-mason@kernel.org> <sashiko-outbox-259578@kernel.org>
Subject: Re: [PATCH v3 1/2] fprobe: Use unique IDs to tell fprobes apart
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 9, 2026, at 3:02 PM, sashiko-bot@kernel.org wrote:
> Can these u64 pointer casts perform unaligned 8-byte accesses on 32-bit
> architectures?
[ ... ]
> On strict-alignment 32-bit builds, this triggers CONFIG_UBSAN_ALIGNMENT
> warnings on fprobe entry and return and risks alignment faults.

It can't fault.  32-bit riscv, powerpc and loongarch access a u64 as two 32-bit
words, and the shadow stack is aligned for that.

UBSAN does warn about it, for example on 32-bit riscv, and that's new in fprobe.
But the function_graph tracer has the same warnings without this patch, because
it also keeps u64s on the shadow stack.  It doesn't look worth a new version.

-chris
