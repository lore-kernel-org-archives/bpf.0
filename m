Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597360;
	b=jiyEObAwpV1ySSX6/EyE98rF78aWP5QUMOrh2N0gG5JR25DB+cXMIe8ozcTtmTUC8Gln
	 9bWN2kfg6WlDfBgoLz4WkRCWI6amfFychyNlyB5U4HhuBCqJnhWt8O1va3uyRl3C7o2kt
	 6hjulQygEq9aspBTetOg2Ns0Nnq9rw8KylNwB1Ln4W2GZOb1s0BF7/zQoCVOGL8gPS7nu
	 Tw/y0QFsp2Viq0Lj/Qe9V1QmmfkMEzCxsTbOTlluj2Yt6cteWRzCa9KqYmQf1vVrnv3Gq
	 mEzB7NdaqIy40bZqtXnncTbQJoovtRvci3fMqT113igHy0N5lLh8bCFdL0GNQ+Z/vyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0UZK34B77v9/4Fyl5W8Vz8TPi7+r1tj4owIqrlUIekI=;
	b=0iRfWkGhaNyzobq3KG38pj2CupwS2iyRIRnrjG416jys2oFV0Cdy10gfF6xXcAszVHX+
	 KOQgjfE9WGmTYutOVElTXdeBmmLrIIjmJxEPvDZmX0jQdns+y9c01ua4S69qQuc1Mp5N7
	 GlulrUXjTKGwGwAhskSq1ZJpd+xscgWzsq1ahIoMAz+VuliGRC6AuGY9qOHA9IrUavdOz
	 d40zcN+mf+kA6RFlRyPOTBcBwoXRFrEtILRei02oXnjvwWTZ89dMXVWLdcZ4RCL/hewYt
	 iKOarjutzBxezFI4OM269WIgqajDffGdTVXUV4wlk+UxPX1k8czVIbaFVU7IE+5U/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk5RS74W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA70606A31F;
	Wed, 30 Dec 2026 02:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk5RS74W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C500C1F000DA;
	Wed, 30 Dec 2026 02:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597360;
	bh=0UZK34B77v9/4Fyl5W8Vz8TPi7+r1tj4owIqrlUIekI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Uk5RS74WHrGf807sF2Fa5B+ImiixaQG7VZeY3z02y4bGC4nF4AzKBDnzyBtCDjWQJ
	 GDLDDHzZHCb/UwxYJR4USVNw8LAm78Sysm0WnXZEvBvn24jeQOkI5wJ3slcAgc7DDX
	 RtVU7lNLHtkpi7MN/CvFIByficO2io0OJRod03TscQnHt3OGOo+9LDDuftEc7u/NfA
	 VGqiK2whMzMIGlX148E5P48nEGnueXMU7lnPCVefgGMF/g3HwAxZ/rvykTrRxtTfVW
	 2t3N1cXek5HydUbc//TiF0VcYzCkJkdBMsFbFcgpP5WIR7enwq8nYknCUIDKD390b8
	 kLUQEKoUp6wPA==
Date: Tue, 29 Dec 2026 18:22:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Cc: dormancygrace@gmail.com, Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer
 <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav
 Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>, Frank
 Wunderlich <frank-w@public-files.de>, =?UTF-8?B?QXLEsW7DpyDDnE5BTA==?=
 <arinc.unal@arinc9.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>,
 Michael Lee <igvtee@gmail.com>, Stefan Roese <sr@denx.de>,
 bpf@vger.kernel.org, Piotr Kubik <piotr@kubik.pl>
Subject: Re: [PATCH net v3 0/8] net: ethernet: mtk_eth_soc: balance
 resources and teardown
Message-ID: <20261229182239.5da6caca@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 00:34:09 +0000 Gleb Pesin via B4 Relay wrote:
> Fix error recovery and removal with shared DMA rings. Allocate DSA
> metadata before DMA starts, account for each MAC's ownership, unwind
> clocks on failure and drain reset work. Close the MACs together and
> replace XDP programs per MAC without reopening devices.

Purely going by volume of Sashiko complaints I'm expecting a v4.
BTW if patches 3 and 4 are clean and have no dependency on 1 and 2
(I haven't checked) please consider sending them separately first
so we can merge them and don't have to keep respinning and growing 
the series.
-- 
pw-bot: cr
