Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780303;
	b=DqWiJGW8m3iSLD0w2Sx0F7azITksUJeOdGC5CghFtY6VcaJamxrfqoPqfJpb9snlDlEM
	 SuWvMuh8sKtCthHgydKEJ+EYVUNNJvsGPrJQd9hNq0/AFjW+t7MlaI9bEebetHUFPerSy
	 rpmURtBRvDidA3Gx95CNbgefS9Lzt0iRCppBzqKxWv9JwnP4QAQ0VTtzg9QdeyoXcoTUR
	 bnAxKcIAS0H9dpW0kXugbDFwDm5KuUCWfKF/W1cK4aWs/dguAftbL6WoQzAcQfM8AIgSC
	 ng7r1UNUDZwynbyWDz2M/l3fVY7z2uC+XF5soqVSJtHxu23DcZNpbYExci9bygW1fLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780303;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QkOZ43CGSikukUE40axQ5uABGw0ktyQG9B8sENm89/8=;
	b=X3ymkA8yQ2z6DsO+ZiTssN8sqUTvL2ywCnAJyaTEHuDFdb6atA0Re4jXglo70viJtiYk
	 qysj6bEVaJflHn6XBDBWDAvikE68SLBJtE67FUg6z5o+3t4JyihuuPPTy21CEqWJmA1FN
	 F1qNRLAiX277Hz2RuDCrNE6cP2oc/ARB9MFf992zcOMxSLWBBkLc0mAwSl409zMhFQBt6
	 lUf1b/vbp241PbwFPr1FtVrbnYj6BxEsBijPZRMmtNnzQCNPbMgG0JQIBbtR553/8xAFc
	 texBBlupyijEmtgNqzj/lN5PhY7oaFzvh5442969nvnxtV6JluCmQ0t/AOxfBPGvN3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su2Ss+pm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FD9606A31A;
	Sun, 20 Dec 2026 15:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su2Ss+pm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3581F000DB;
	Sun, 20 Dec 2026 15:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780303;
	bh=QkOZ43CGSikukUE40axQ5uABGw0ktyQG9B8sENm89/8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Su2Ss+pmPXVd8sC5N7CStebHSV2BdQBcmrlCFFGUaaUleYT114U0NsxNsTPEAUmbr
	 AfsiLTntsjvnV7k8IkZHeqdsEq6C6Py1UG15jFZVoT+EohIlMQIMBJ+fdVTANLZhFv
	 jFnEjO17DPLVYdOA2aeWhO5OJJFSEVmRw1sc7Z6cPnsFZDJZB0BI08HXDk4wEHUuxd
	 4ePZQGQpjvrV5IcZhRgdjqFeM8pALe9k0sJpVU2QfNc6xqM3g90qupy5nRh0uDjh7U
	 uczIrWRFAtazydMFjGMNlEk7Xv2VJmfbWdQV7LQ6wQ763OUi7B4+/if0jEROpdh2VC
	 1neTZXw19LJGA==
Date: Sun, 20 Dec 2026 07:25:01 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Jitendra Vegiraju" <jitendra.vegiraju@broadcom.com>
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, linux@armlinux.org.uk, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, linux-kernel@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 bcm-kernel-feedback-list@broadcom.com, bpf@vger.kernel.org,
 horms@kernel.org, florian.fainelli@broadcom.com, quic_abchauha@quicinc.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com
Subject: Re: [PATCH net-next v10 4/4] net: stmmac: Add BCM8958x driver to
 build system
Message-ID: <20261220072501.2933696a@kernel.org>
In-Reply-To: <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
	<20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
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

On Thu, 17 Dec 2026 17:56:00 -0800 Jitendra Vegiraju wrote:
> +config DWMAC_BRCM

We are wrapping up the 7.5 release, I'd prefer not to add new kconfig
symbols this late. Please repost in the second week of Jan (once
net-next reopens)
-- 
pw-bot: defer
