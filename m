Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102088;
	b=v6k+P7DV1JNKOlGzkQPRW+jr7Gb503l9ySgtnPpt+N8CaQsW6pZ3XuJNbM6aXfywmMaH
	 tdhEDZ+NEW+lgflMzrNOHl71xy4b0fzpndzdU45Ok92pJ2UIFMDyHcySWFjc6JvoLHkX2
	 jfb09Locwea2doppS7WJOuV3mLAFjmdyZw5UXnczi4F52afAaXw899sMKHRX7f8VPujSl
	 b30E7oX7oMKVAS0GOr/hCt4S1ireInvX3H2K2VsAUZ16ScL9YaHFtSUjcFsaQ3uVIJq//
	 N599k9ppYFAZdT3fJAjCtvJb0FA/mr6H6pWiuF0qKlZsVGblL8u3s6v2P8DxQUdUFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102088;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=od/pcMK4cXwIYCLlhkN05eUoOO7vDHMqjvysqrMZD8Q=;
	b=VZtS2A40vPVnG9c/IYXPjPoW4IgVW7GcZMkq5QJx/+Uyza7CiolF3Rk9t855rtc8XsHF
	 wVdznRSkvJA5YsER+v7QcbwpFUCTnehifvjdVjwO+KlWzHmPVvOho+fgWt5R5ZcPcQVPT
	 8zhUMpglQyjLfpH7vLaH7LbruF/C6kGcjiJQeWwN7RWrTFCPGEZFLtMqxuzq3mluz/Sk9
	 cWUDMGbX1HG3SIKXFo3hUu6ldCP6Mp7NwdpA41dj1HTt4ZvSSxhkCpfhM0/QGFrKRupKU
	 wTR/003yC9e22HTEn5dJGlbGxf6xUmf0+1i4N7kcENQhvI2llWLLSuAr5TZ8vb3jIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=raNsXYmX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=77KFr9UP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EAD606A31A;
	Thu, 24 Dec 2026 08:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50EAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=raNsXYmX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=77KFr9UP
From: Kurt Kanzenbach <kurt@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798102085;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=od/pcMK4cXwIYCLlhkN05eUoOO7vDHMqjvysqrMZD8Q=;
	b=raNsXYmXW7DrQeMAB7HwuxPeusWp/l4Py5F3NOo8fwaLwoX8GGmN3tOUVLGOXsBFbXahMX
	6VLRDiPaiCAAR1ks7c7vPw+1kQQI/rx97w62vGECLSNZ1bkV1m31QWs6fzsumje2dW0MA/
	a/w3aJhpQoASTh8c4nDBoxa20YwVw+iBDBxUEMTnkdWDacJyr9p0msX0PyPJHRRv3ZWvLp
	4OQcZKFTo2+AcI78bwtjzIvP76EOJ+h0APhn9QO2sST3G8fYIfpRa3CUMu4CIiJuAT8vw+
	FnGyEpKOCl4Ktu1BNKgiau3Ca54mrd++SEnsTr2QEpBxiW4D3GwFTR8DnS2vbw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798102085;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=od/pcMK4cXwIYCLlhkN05eUoOO7vDHMqjvysqrMZD8Q=;
	b=77KFr9UPvRLm4vKh7PgkY4mGz1ByFrj/5XWuOQNRrB9l5bBLGu4IQttOc8fofEZA+UiU/t
	DWndHmjC40q1lcDw==
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Eric Dumazet
 <edumazet@kernel.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer
 <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav
 Fomichev <sdf@fomichev.me>, Song Yoong Siang <yoong.siang.song@intel.com>,
 Mohd Faizal Abdul Rahim <faizal.abdul.rahim@intel.com>, Ong Boon Leong
 <boon.leong.ong@intel.com>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Nicolai Buchwitz <nb@tipi-net.de>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net-next v4 2/2] net: stmmac: Stop Tx queue when
 (en|dis)abling XSK pools
In-Reply-To: <03a6c55e-1447-4a3b-8cce-f676958c4720@bootlin.com>
References: <20261022-stmmac_xsk_crashes-v4-0-15c0c750bb96@linutronix.de>
 <20261022-stmmac_xsk_crashes-v4-2-15c0c750bb96@linutronix.de>
 <03a6c55e-1447-4a3b-8cce-f676958c4720@bootlin.com>
Date: Thu, 24 Dec 2026 09:48:04 +0100
Message-ID: <87ecb7t67v.fsf@jax.kurt.home>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha512; protocol="application/pgp-signature"

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Wed Dec 23 2026, Maxime Chevallier wrote:
> On 10/22/26 09:01, Kurt Kanzenbach wrote:
>> When enabling or disabling XSK pools in parallel to Tx traffic, kernel
>> crashes occur. For VLAN tagged frames that happens in stmmac_xmit() ->
>> dwmac4_set_vlan_tag() and for normal frames in stmmac_xmit() ->
>> dwmac4_set_addr(). Both of these functions access the Tx DMA descriptors.
>>=20
>> The XDP pool (en|dis)ablement frees and reallocates the Tx DMA resources:
>>=20
>>  stmmac_disable_tx_queue:
>>    __free_dma_tx_desc_resources
>>=20
>>  stmmac_enable_tx_queue:
>>    __alloc_dma_tx_desc_resources
>>    __init_dma_tx_desc_rings
>>=20
>> NAPI is disabled during that allocation window, but the Tx queue is not
>> stopped. Therefore, add the stopping of the Tx queue during the enabling
>> and disabling of XSK pools.
>>=20
>> The issue can be easily reproduced by:
>>=20
>>  1. Run iperf
>>  2. Run application which opens an AF_XDP/ZC socket
>>=20
>> Also add a dedicated queue check for the XDP Tx paths.
>
> I've been able to reproduce the issue.

Great :).

>
> Patch 1/2 of this series has been re-sent by Wen Yang, do you plan to
> resping this one with the sashiko issues addressed ?

I do get some hardware (imx93) in January and wanted to see if this is
still an issue with v7.4. If yes, I'm going to respin.

Thanks,
Kurt

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJHBAEBCgAxFiEEvLm/ssjDfdPf21mSwZPR8qpGc4IFAmss3EQTHGt1cnRAbGlu
dXRyb25peC5kZQAKCRDBk9HyqkZzgtfBD/0fGdU8ZeYaR5f5/Y4WlfaY7ye30uf8
Rfy7x4K5xd7VeQvn99jXi/2YAgvMfJCIuBF9R3kOaHOLGz8uj9/NaokutUjsYkJY
j/BR1FlVbVv3tc/xnIEGWF1HwtaE+y4qRCsn+PzpAZ1xNfSD++A/+9E9fakjs8nC
U8RLy1v956hCrZGcn7L2OIYiI259kff5AGoYgfB+JdEVk238IB6fCdQGKI7ByA4D
5Pk5i6Kap6qoXUj3lEjQmG+ij39JlmMLpbDkeP10XsPp68ZtRUBoxBmAHYW6chng
L/gCsaJMNR/xqmxNHxX75S/+T6xgUArtsXMXx25qY3lbJjBjaSq6ic4XIIj2hQYJ
aYO7Ztk8VxGyDCvT4KJw5y/ZnFe1UhtzFNq6slc2kq7EFPeBFAe+meLrqLBd2rqk
68MOoAAUIzVv6u9c8VLCXzF8uyjgLLwT8S0uQh27sjqH/0qdRfDn/qKKL1AXLKbr
iXL2ZyGM1MuQ4VkqPVg4yv1SVN2Gqndf24w1SGxEHMYn/v+2oejrmHUdoISAXW1m
GNTor3rBaDHmB1MGUD4H4lu8i3Ha3CorsT8X8HF4PmluP2Vr1eF89SyIqukCosoA
N4gBxFrWUeT3MRlfE6Xd4genBm8+4BIF2ilFN/nvV2uC1KmpxvL5+HQg5QrV5uUV
/QmxMRyhTsGjDg==
=MQcP
-----END PGP SIGNATURE-----
--=-=-=--
