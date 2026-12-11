Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989416;
	b=DQyZ7jAZMmzIQ4KMUcpPEVc95bpR5w51vpZXUzFM8ypGDx+o2a0t9N3XeWNqXic+ZuLC
	 NZ54XZfQq6EVb63SfqT5rd1egHZaWDLgIi7Oa79ONGi6aR71gZsz81P5pPTaMx0ts1Q6a
	 bYYnDqcQ55Mpez0VAITK+RtMhhTo8ZLEoAlo/3JCjmnZ/LKQ0qFX+DCBfpVimES6ZAYNl
	 x7YOO82m9L7OPTJEJaBctXG7xwKJHu69dMwSLDXphnSVgqEE5LWh21yf59VV5v7drJSGO
	 EQu0cVnCkQbkp/4D3yDlB7dUo54H3TEkRFNfeI2XttAEiL/7p2fmMxRGKzSzeHX0cIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989416;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dc8JQt7gfUVcmLOxBcdQ55T+gxaqZulkRxNM9gu6VpM=;
	b=eE0Dtqt5+IPDW/kZxrufMCWfF9W1NzzPuJHkmoshrTHIPTePemySuGJ3AODXb2v0LxnM
	 wPizjtof9bBlcgPHrhlTMa8IRMIp79qQXUAJKGyJ9fnaUn5d0tOaZFKvQ/ef+9zDmx04F
	 +W0j/tlf8CWAQAm2dNN30VDRIh03VHkrs4KFG1wAw857YHiirrwkFaVi9Rm+NTnY99s1y
	 1qa3eU35YMkJ11UBWkoDBvSuXKPAmBv3u5Pdyp5CzEE/Yitdd+1ycFGFURlj2TH3MMtQB
	 msoJdaAGuhfpFQSJR4n3PD8jKu3IX9yKgHYUl1yhXF7ouLclyUuXE8U51pcT4cxCz2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsrOaCcW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAF1606A33E;
	Fri, 11 Dec 2026 11:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsrOaCcW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3351F0093B;
	Fri, 11 Dec 2026 11:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989415;
	bh=dc8JQt7gfUVcmLOxBcdQ55T+gxaqZulkRxNM9gu6VpM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QsrOaCcWUY6HV8Bi+mZQpzFfPlFPtpDlT/3MR4H45Xu60iVeKFFtbiVj5y2W3l8gD
	 9rjePYKEBona4CgzsWMVmn2eWQFR4a3d98Jy3DBe758bgcDcGZFJY9dE68OLj5HHHI
	 BUXzGX4KzVVqwJjI38lX3RhmfqavH1xaUjOe7zsla8+P6H8ITTIYl9+waQJCeWbU3w
	 j5LDL+vSYd/2Ys3xca69rKoQwDq5eSTskVIg9u+85sWxXbfrG6jNgzsQsnBjvIEDsO
	 jC93mSTdzOYuCE+ZqnCBrknbUR/FgMILbgTwold/NiqdW8UemKc9QDY+cypL6qBkWP
	 +snBDnPCqSBUQ==
Subject: Re: [PATCH net-next 3/4] eth: mpnic: support configuring the RSS key
 and indirection table
From: netdev-bot+sashiko@kernel.org
To: daniel.zahka@gmail.com
Cc: alexanderduyck@fb.com, kuba@kernel.org, kernel-team@meta.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, dimitri.daskalakis1@gmail.com, mohsin.bashr@gmail.com,
 edumazet@kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, daskald@meta.com
Date: Fri, 11 Dec 2026 11:43:34 +0000
Message-ID: <179698941452.3148.17148695991827861403@kernel.org>
In-Reply-To: <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
References: <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The ethtool RSS key interface added by this patch reports and
  accepts a key longer than what the driver programs into the hardware.

--

eth: mpnic: support configuring the RSS key and indirection table

This patch adds ethtool ops to the mpnic driver so the RSS key and
indirection table can be read and replaced with ethtool -x / -X. Only the
Toeplitz hash function is accepted. It also makes mpnic_rss_indir_size()
non-static so the ethtool code can use it.

> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
> new file mode 100644
> index 0000000000000..a299dd785f128
> --- /dev/null
> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c

[ ... ]

> +static u32 mpnic_get_rxfh_key_size(struct net_device *netdev)
> +{
> +	return MPNIC_RSS_KEY_BYTES;
> +}

[ ... ]

> +static int mpnic_get_rxfh(struct net_device *netdev,
> +			  struct ethtool_rxfh_param *rxfh)
> +{
> +	struct mpnic_net *mpn = netdev_priv(netdev);
> +	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
> +
> +	rxfh->hfunc = ETH_RSS_HASH_TOP;
> +
> +	if (rxfh->key)
> +		memcpy(rxfh->key, mpn->rss_key, sizeof(mpn->rss_key));

[ ... ]

> +static int mpnic_set_rxfh(struct net_device *netdev,
> +			  struct ethtool_rxfh_param *rxfh,
> +			  struct netlink_ext_ack *extack)
> +{
> +	struct mpnic_net *mpn = netdev_priv(netdev);
> +
> +	if (rxfh->hfunc != ETH_RSS_HASH_NO_CHANGE &&
> +	    rxfh->hfunc != ETH_RSS_HASH_TOP) {
> +		NL_SET_ERR_MSG_MOD(extack, "Only Toeplitz hash is supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (rxfh->key)
> +		memcpy(mpn->rss_key, rxfh->key, sizeof(mpn->rss_key));

[Severity: Low]
Does the key size reported to userspace match what the hardware is
actually programmed with?

mpnic_get_rxfh_key_size() returns MPNIC_RSS_KEY_BYTES, which is
MPNIC_RSS_KEY_QWORDS * 8 = 56 bytes (448 bits). This memcpy() stores all 56
user bytes in mpn->rss_key. However, mpnic_rss_write() masks the last qword
before it writes it:

drivers/net/ethernet/meta/mpnic/mpnic_rpc.c:mpnic_rss_write() {
    ...
	for (int i = 0; i < MPNIC_RSS_KEY_QWORDS; i++) {
		key = get_unaligned_le64(&mpn->rss_key[i * 8]);
		if (i == MPNIC_RSS_KEY_QWORDS - 1)
			key &= MPNIC_RSS_KEY_LAST_MASK;
		mpnic_wr64(mpd, MPNIC_RSS_KEYS(0, i), key);
	}
}

MPNIC_RSS_KEY_LAST_MASK is CSR_GENMASK(41, 0), so the device receives
6 * 64 + 42 = 426 key bits. Bits 2-7 of byte 53 and all of bytes 54-55 are
dropped without any error.

mpnic_get_rxfh() returns the cached mpn->rss_key, so after
ethtool -X <dev> hkey ... the output of ethtool -x includes those bits in
the active key, even though the hardware never got them.

Hashing itself is not affected. The largest input hashed here is the IPv6
4-tuple (36 bytes), and a Toeplitz hash over it reads at most 320 key bits,
so the dropped bits are never used. The only effect is that the readback
does not match the device. The later patch "eth: mpnic: support configuring
the RSS hash fields" does not change this code.

Could the driver advertise the real key width, mask the cached copy in
mpnic_set_rxfh() so the readback matches the hardware, or reject keys that
set bits in the unsupported range with an extack message?

> +	if (rxfh->indir) {
> +		for (int i = 0; i < rxfh->indir_size; i++)
> +			mpn->rss_indir[i] = rxfh->indir[i];
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-mpnic-rss-v1-0-76f5baa71327%40gmail.com
