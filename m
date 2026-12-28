Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471333;
	b=1O94c7DlpzUx7ivIKzsRkK6F2IlTv0Xu4daYhP+vYLvyl4106j+zOvjF3gUDGGjFin8I
	 n8qyjP923+ncaj17Ze3zimkKs8PbFa30at6mMe260gkj4qQY2suqER55mNDyWCzoxCkwD
	 pdvexM3jn3+erTMZIG/zBixzOZci3X+sLm82vBhA+8+ZU2h8bIEJKZ/eHqAt34UrbakAP
	 Yo+Z11SM1bglEXLLdk2uXPo/QrocwTQecz4UUecc5NCYTSFyIvyPKSiH2mQvXnnGDsVgg
	 oqvnBBGXVW6AMAqtVjSiXHA2hdYhD8JyF61A0zZqqvLO+MXSOZsl7bZmoKDSHGH336g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
	b=ADMo7S6oTLKVmxYrc7PoDHWXFu+kTTNEVsY8+gPOhtP8nKE/daqs634IrBPvNCq5BDDq
	 Q/k83tZdnm3VmZSCvjT9eu6LZDYzijtsrVUTDSHBR0Nqzf+jDQm6EtzCSUtgP8EfPdnXK
	 KoEWF/vEKSns3xAowOhs/xQa6HAjmsagPYVrvpAr/Gf5ckps87Vqb3SBUjHumc+GeTOIR
	 iGt7tyVMP9IAra7LflVMqAE41jDDXOcXoEir16mONGNyrZ9riUn/ckdk19iT7sXzIzKmc
	 w4zuzmuJ/f07/pMnQ+xAGrkHIHahb60ELm9C9A2IdkOgQCJMoa56KuB1ijHFc5pY9Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jKsd/p/r";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4580F606A684
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 15:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4580F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKsd/p/r
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so2900908a91.2
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 07:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471332; x=1799076132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
        b=jKsd/p/r0okZ3AdmHTPI7ZQbQa171P7FEy3ysalbzRcO0y2kShMP4J3ek8X3mhNSYs
         F8OUpcOgLDi+B0BfSfCfjwzqgpUNJu5yGgPwGjTDVVrsnfka3K0p/Vpn2w+axx64yuFz
         1nO4k/HpjjP2IZQX4sqP0o53cwg1iuckwxugm5N+W0edrQmJsG44PWgQiGtym5fqjKGw
         Dr61YbU0WUUP8lCsHehvW0W225v6jf9knXQJf7oLgwIIhIN3ajLV6ztkpewKO/9/CDsw
         BG8hrmZjXifDAsyJrZbU7pNa69plP4E557jmfO5y8yUw17U6BHzRbfW9Gyi5nZkVy2oJ
         RmPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471332; x=1799076132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
        b=chRW8pMjjWTPNkajuWWBZC2fSNBMeahF4sz4L0b/eYmD/8IuacgWDnuyiHl2xE8ZzV
         L/un+9qeofPPzPpXFQH23rc0EOisLXAPVrLVCAoz12QYYIQ5agvjEdge3A6weRQFDxR/
         dRw0ro7Jq9+KkTR2RNd+6VZdzjul+gzdRjF2XnPHTAbOWgzzbdhdMrn+5/i75SMRtDvZ
         gA5lVO+fgMMDThr6BJn7xEextiOaOXSWNO+6jOC3W+DBTnalxpNIU13pUymvZk4ppEz3
         m4zfCQ/dYK/KKFOJi1sO2SmO7s6pBCksHnMnDT91YVCIEs+52xDEOwh1gcmtpIp4mJBS
         JZWg==
X-Forwarded-Encrypted: i=1; AL+hErGK07rXD/tEoMUwBTTA8jIlp7O8Hv0WxSwkwoZu8U/k+X5sBlWS0kRriw+4jv7AsP3WDU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFamg+IXTVTGHIBWI1TZjxcNsdaBkxT57/E++BbrWIbyBU2DN4
	ABz96zTunRzNSiYZyKTD1/WmMfsLxFwqDBY1xiqXosg5BRKkyYDRn2FOuf5N2w==
X-Gm-Gg: AZFdTZeCnOqgkOEAPHVaLhFL6RzFTHvzr/xSkwzENrFMKjI8DxkxBcXXaq+In+fV9yJ
	CrCRix2TP+6gYHAgjUVhzkALGV2mBUl0E5rV7ji6Avi404h3V6xGpP88oMQZRoczU94ksdvCXUW
	CwqeQpG1OZHSiagXpXSJQLPBpt7sU0dRDhWvqd6i/OjgFJ3QfVMJkQfNPNdoAKMIxPKGTk75+L3
	G7oOmWnpFFz+NwFaQt07/Ok1oROWZyWGVP5BCdbK9emldgJigiMDvJr9R+RuyGgHE/l9ayQQf/X
	RrLGewdt+/ZGCEGA4Dfwws9RK9UI9Q3kcDoyBvkp6FzJFBovYOzzmNxFSkjr+GSmr3mVl5Y1FJp
	zY0raXWCvFiiBl7/qR+VE4k7ORzmXU92Lu9zkzdwZtcRsP8dFcKeO8IOXdonTTC/mUaXvwz3EH+
	Wab1mcuRKTGFOYgIjzXGfrLUNyIodsdBhC+TNZbPJKkTELGELpZQdDtIXv3P2i6SQHwzl18auu+
	8Xb1XP15ic/UqzWkDDKBMNCpebDwFrP7TqLLSQ//tjpkuOY22V0ZResaZ3PjnHIa4/hfydvuuSI
	i8aRSqn1IXD/iRulZkXw1Hq1SjxlChyTaz7Cir2spM5K3w2GiNL8gFj4CO+88dES
X-Received: by 2002:a17:90a:1c0f:b0:3bc:54f7:44c4 with SMTP id 98e67ed59e1d1-3bc54f746a6mr4315583a91.55.1798471332475;
        Mon, 28 Dec 2026 07:22:12 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm24309856a91.2.2026.12.28.07.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:22:12 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
Date: Tue, 29 Dec 2026 00:21:57 +0900
Message-ID: <20261228152157.1672-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
References: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/28/26 Nikolay Aleksandrov wrote:
> I'd fix this in a more central place for everyone instead of sprinkling
> these checks all over.

Agreed. I tried three places on net main, with the reproducers for the
bridge and for bond_handle_frame(), which has the same problem. All three
fix both:

1. act_mirred drops a packet without an Ethernet header instead of passing
   it to the ingress of an Ethernet device, like bpf_redirect() does. But
   redirecting from an L3 tunnel to the ingress of, for example, a dummy
   device works today if the packet just goes to the IP stack. This breaks
   it.

2. __netif_receive_skb_core() drops it before calling the rx_handler of an
   Ethernet device. The setup above still works, but not when the dummy
   device has a macvlan on top. And the check is in the receive path of
   everyone.

3. act_mirred adds an empty Ethernet header (zero addresses and
   skb->protocol) in this case. Both setups keep working, and the bridge
   drops the packet because of the zero source address.

I would send 3 as a patch for act_mirred, in place of this one, and remove
the bond_handle_frame() part from my bonding patch. If you or Jamal prefer
1 or 2, I can send that instead.

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
