Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610989;
	b=ziWXmK/Fc/GQT5JxsbQF3LkiVWm5rPKeVuSSgbNAYSCdxWQK41GxFJyOAVMeoqu2dzt8
	 8PtZhEcohP2h5828Kb4X+3WB3LAfZ5P+4xbJ3Gx3RK5XSLoINfr8z+6AtOYCHBMt/oATr
	 0n1grP9KUlkirqrycjDYAhOspEPQIFv1fL+tOc6RCaBHMBMtBxEJMPpQAp5vQE27TaBrh
	 P0BujDpERZvHL13wW2cMdQL9wlZIUXmLOyiabFV3teKm3Hb2ip1mSRZ8uKDAONTYXRoTs
	 9aeEbkK6iObFx/oBDmvKPoJPLTJCBAvAlVERq34pDk205/aldlhqWJ502VY13cTdFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=tSp52xNa2hYc/umwo9AnB75L+VGs8dRQGDd84sBg8jfpa/zytaq+mrD0iNd8DOOLT6yf
	 KhP4o4L0CpF6K8/vFAyenpU/NIsYa3zx7Ynylm/222hnC8+GWRK0Tz4o8roWaioUV65HK
	 uiMsvTL/QGLP6QF6PDkk8Ua4PB88VAR8Y/70uGsAXKEXyCugJEwwWq/Z1KjSiYTlkHIxF
	 UFPfo8DWva2DmeWlU/Zo7BZw8Vpc+yooBpvC/z0Lz3m5SqtYAgy1hvcn3Ra5nlKpymYAf
	 VcG4p27wK7/KUHznctqBN6JO1P/h5BxDpbN1loey1ltVS7yw4cAtbR1F8ptnhdVAEiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV6xWeIV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338FF606A6B0;
	Fri, 18 Dec 2026 16:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV6xWeIV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F031F000DB;
	Fri, 18 Dec 2026 16:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610988;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XV6xWeIVKKIPKtOHbi4DTsge90B3dB1Zu3yHkGxxsm3GW7VRDP0Hh5UBrrzErq8S7
	 bVrPuZhrJba4WMU7Dx62cGX491K43kxbYhRN0D2Vy3vS20ueZEF0g/6ysjJtrdGTWg
	 Qq7GTI/aga8+PQGXSnlHHBJsRgmHXlV2Jp4WeJLpizeMFhRLH4GwtKSQuc0feWzZPb
	 4kdh8ahW9XtMRHNCPngfWdHVkGzxpWHifti3xaIONsOSxPpNsJbihXXQ+WsQwddDe2
	 h35zN+MEFIUzjbwmVUbZnTZlW6fvypVp2oJpPVfSGaUmkRcciKRq04AQYVy1h79AK/
	 Ujfgo04Am5dLA==
From: netdev-bot+sinfo@kernel.org
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Michal Kubiak <michal.kubiak@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
Date: Fri, 18 Dec 2026 16:23:07 +0000
Message-ID: <179761098744.382735.6367462886115926125@kernel.org>
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
