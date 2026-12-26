Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260191;
	b=Bf4XiljNBxZ2ks11iy9qfzF80SM9jdPAMxJ1q5ddUz/ZKjt4495ZF+vyFAUm5kNo87F0
	 rJVMfL2uY/GWL3ugYrQW5pSyI+tkWwWr+h1s/C1LX3k+LgEnvlxQ5ZYDelAjW9iJ7aZDU
	 EVfDlrdXbuNBLfp9y0QSG1MufeoVlB/wey+cn6UJoM3d0ALNvYB/seCMY1yySG4Lu73SU
	 7FuVwuddSvdwt9JcgclDawQAiWBXhfh/81lZN84MmomhqEIYVMPY1s/twusoYk8iHMl10
	 3xjP/6muRirm+Pb2DBL32zLcmLqzQ3Aakso8ZOSVHfzagfvvyiP+QnZ3gC+NnCWgAcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260191;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OgoUNCIyF/INXaFvBD6iZBk7tyvflgwEVgfm/Y7EHVM=;
	b=jzOhqH8B/ufgbeCgSGb5fbcjEv7GYMAZkVa9d6glZfHQUoxc+teXg8E1gPYyE8yIS31T
	 ejvI5G5GqpwP3TtR93P8sfJW6eH2CfSto0U6JycrpiZbAvXAft5LdUx7b88/nxLTN5J+0
	 2m7aDS5u6+kWkY9M3DwJk2cwwWWzK1qWBe/qcXYyxIG6+QwBdYoHGFt7xGUowG6NVzSBV
	 InQlxcbq6VLFFU5Gcr/w6XwTuavDcGvpXXXIQvIcP8+/gvY7b0GamzNkN/dxxYh0PRoxz
	 KBontFBE0VerQf8vFBb7f7ntn0kfAT3eCUpouFHc6RHkL8i7+6P5UTNwW5mLwPV6pgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eldumwi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F84606A31A;
	Sat, 26 Dec 2026 04:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eldumwi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C1D1F000D9;
	Sat, 26 Dec 2026 04:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260191;
	bh=OgoUNCIyF/INXaFvBD6iZBk7tyvflgwEVgfm/Y7EHVM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eldumwi6x00UKKqYrRfvN5QXgZu/go8IKBkZgGkvVi/q/WYP/Ct9hIWvn6eMBUWR4
	 3WNVGxga1c2HL8DSQZskVo+0I2QSxOIqJqQQcmEfsRspv+qaQRDnDvVuoswOFhzDf2
	 eqLre10ViswfhJVS2JozlsmOxtnFWXfVczoQCKAWm91zS45qLF91mptxQyArXzgvij
	 Ghy4uAc5e703TtuXP5+DWg39OvBP+Dix0oFEy1xSiUMZbG/h82ZqlyVqQ+iiFgF5pr
	 wlrsvHAK7ESOl8iApmHilfZCy21rbzP0iCAEKGlB9Qv7Vr9mRzYg9DZ0S9KqrGexHi
	 9Ei0T8y2wM8dg==
Subject: Re: [PATCH net v8 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
From: netdev-bot+sashiko@kernel.org
To: hongmei.xu@oss.qualcomm.com
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, brgl@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux@armlinux.org.uk, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
 andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org
Date: Sat, 26 Dec 2026 04:43:09 +0000
Message-ID: <179826018922.179043.3885607930829545927@kernel.org>
In-Reply-To: <20261222-stmmac-safety-fixes-v8-1-b9c81659dd5d@oss.qualcomm.com>
References: <20261222-stmmac-safety-fixes-v8-1-b9c81659dd5d@oss.qualcomm.com>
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

- [Low] The commit message does not give the real root cause, and it
  understates what the patch changes.

--

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This commit adds a pre_reset callback to plat_stmmacenet_data, and
stmmac_reset() calls it before the DMA soft reset. The Qualcomm ETHQOS
glue driver implements it to enable the SGMII TX-to-RX loopback and set
RGMII_CONFIG_FUNC_CLK_EN. This gives the DMA reset a clock when the
external PHY is not providing one.

> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

[Severity: Low]
This explains why the PHY RX clock is missing. Could the message also say
why the loopback workaround from commit 3c466d6537b9 was not active at
reset time? That looks like the actual root cause.

ethqos_mac_finish_serdes() clears the loopback on every phylink major
config:

drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_mac_finish_serdes() {
	...
	qcom_ethqos_set_sgmii_loopback(ethqos, false);
	...
}

Before this patch, the only runtime path that turned it back on was
ethqos_clks_config(true). That runs only at probe and on runtime resume:

drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_clks_config() {
	...
		qcom_ethqos_set_sgmii_loopback(ethqos, true);
		ethqos_set_func_clk_en(ethqos);
	...
}

stmmac_release() drops its runtime PM reference with an asynchronous
pm_runtime_put(). stmmac_open() takes it back with
pm_runtime_resume_and_get().

stmmac_reset_subtask() closes and reopens back to back:

	dev_close(priv->dev);
	dev_open(priv->dev, NULL);

In that case the device normally never runtime suspends, so the loopback
is never turned back on. The reopen then reaches stmmac_reset() through
stmmac_hw_setup()->stmmac_init_dma_engine(), with the loopback still
cleared from the previous link up.

Nothing in that sequence depends on the safety error. Any quick
close/open on SGMII or 2500BASE-X boards with needs_sgmii_loopback set
would reach the reset with the loopback off. The fix covers those cases
too, because the hook sits in stmmac_reset().

Should the subject and description cover that wider scope?

> Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
> and function clock enable), and performing the pre-reset check in
> stmmac_reset() before the actual DMA reset in stmmac core.

The phrase "performing the pre-reset check" does not match the code.
qcom_ethqos_dma_pre_reset() only writes registers and does not check
anything.

The message also leaves out two things:

  - qcom_ethqos_probe() installs plat_dat->pre_reset for every qcom-ethqos
    compatible, including the RGMII-only ones.
  - The hook runs before every DMA reset (open, resume, MTU change, reset
    subtask), not only when recovering from a safety error.

On RGMII variants the extra FUNC_CLK_EN write looks like a no-op.
qcom_ethqos_probe() and ethqos_fix_mac_speed_rgmii() already set that
bit.

Could the message mention this, since stable backporters will use it to
judge the scope of a Fixes-tagged change?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d%40oss.qualcomm.com
