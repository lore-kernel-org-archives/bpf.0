Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008205;
	b=Xty49ECEFbP2i5Lk76/vbckV8q8+kNp3lbcxYybt6BL8A5AdUa2d98+Zy6fZ/krssx1T
	 rz5DY9VoeepC//7XgcRJpp8wxSST6ax9nUN7425OFoxYXZ3BeJ4DUs1P7K0UzDiyXxSw9
	 UpFJQ/F6JhCBiqd6P81hvyt4n6X2PsvYNt2VYoFOkys06zOT8ZR39WuyToRBlHRlEUWSb
	 zeh/nxwWXWwza36MM11qU8pvTirjECLh05p8BcpymzgLvBZgq93wbvm9afWa5bV3E78wT
	 /okRQFMPCaCAo2LAIR+Fe+QQRjVpwSVmB3ESw85jCPRUdAglKDq8J0JBxrMOMLGNaUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008205;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=AioCcJnHabnWk8AD2na1o/nGAjCWUPbmHkDqkHixHss=;
	b=V6B26RwajlM1/IAKcbuf+fZJbfBe3sm2gMKrZ9qXKRcdSISuRmQiW+G2ABR8Ct93esNx
	 dzfdq+mSEDp8VQqcGFwnTaNeeLmkiUvUl5GBxTNRFnMEC0Rg9P7bs/fyqk936LIRKdb4T
	 AqtkjdzwdcXQwdz/yG1fGYwyDvCM2dwBfL236W9XL0WF/cqr15oo8o+89r5k5mJDADg8Q
	 /xtKp7wQW7XVYEKVx44x4xgh9w6ir4Q6RYGt+m2CaHosLD3ZFyG+dekRdrob1dVUnyKA4
	 U3wsDbQTgZHH4LZiv318AQxduekeVLQvqp6RMTY2XjP2KU7/dxPwUYoB2PYG6qXje1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538F4606A33E;
	Mon, 30 Nov 2026 03:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538F4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpgz14t1796008183t199c56fc
X-QQ-Originating-IP: oYeyy2KokcBjuJjr3SjitUVmPPe0D1NAMfrR0qOcsQ0=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 11:09:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15975789788538742294
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: netdev-bot+sinfo@kernel.org
Cc: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xsk: Fix locked_vm leak on partial pin in xdp_umem_pin_pages()
Date: Mon, 30 Nov 2026 12:09:39 +0900
Message-ID: <76E4D263A3108FBF+1796008179.199389-sinfo-xsk-huxinyao@kylinsec.com.cn>
In-Reply-To: <179600754683.3305.2206343815196330985@kernel.org>
References: <7E0188A1F2D2B61B+1796007332.199083-1-huxinyao@kylinsec.com.cn> <179600754683.3305.2206343815196330985@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: OHYeUdyRmGQYsYfdmsRDwzpIYM0w0+l+TacZ3NTrL/vH5L3y5hKi6eht
	+Iywc6pmNrkowtqA74QTV2OB018lPmgUFbOiJk5j/sZhLtBVKTUrq0I3ift+0pSxqvGzDI5
	nYun131oGghMehPt3DQnrV4daqdv44PLo9wkvzVwXbeMqCAX+edMWG9gZPSehWcS7Fdje2a
	kwCwiq49Pfgg5oeBTtUiovCqjAw55JlDZn3HVMLuTwdMmdVDGsbM7qr7UPqcHr0JpALrwYU
	3lOX5cavfwHZBek3iDXvxH7+swkyZNVe/KC3gEC9eliyMcZIYEPjeJQGuLnXjBqRGY9js8Z
	zaVzcQMc067s0FOYerQepaG/NMHj0q8OjzHMmydANc3OKz0NA/DZGU/rB3pqGP4mZgL24vz
	0aNbKYwzh5hf7tB/Ih7X59fjM4wcBuY3ua8s/97evenevBbo51mcrPBumwfDG7ThMneEAbG
	wFbmnUDQnO98erestnTPldEoqN4hpfmv0oYtzUDV91oXTUUn/iDEmNod7kxbc/xdd3fDvDw
	CfJYjNFZkd+LtPK1C2WTN1c0mRqUN7Jxq27CchrREJfEq4Efok9BsfQGb2eXhdvjEMz+ttd
	EEgS6J6ewJbbrDnndyJVPw6bPh123wXpYMKQ/k090aL2huINf/nI+tzrTTFZkTHSH7z6DSr
	H2pCVHQPCTYPwDmaJOLPU7NFbwSS3zOhySBmAJNGE45sKP+K/Wh54zFH9EOhTrzi6ggirTB
	Hbxpx3zRcDsa64le2Qb96y0GY/0nddfy1FgZPm58lh/mRZCCahFcxxKigg6HYKFJFIgwoBH
	edDnu77mYGjcjILyZgppwyToRCs26nOrIVb4FyVNmCXVeldQplqSsXHtEhEpefmvvEzW3Hl
	ao+QZ4Bpv778Ni5I/j8yv2RjFF+ijK1iZg7KV7LMbHzWa1UQuqXEreo1d0Oz03rD7fbT6vH
	sCBtRHPAXnPwNoZxf8uFMHj9Dq3RM1X2s/+5TwlrLeYc3poqXX6E3O7Og63yFLPz53btnKv
	brP6+8xcw2JWvFWLMf
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

On Mon, 30 Nov 2026, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

1. Discovery: Found during a GLM-5.4-assisted code audit of
   net/xdp/xdp_umem.c and verified manually against v7.3.6 and mainline.

2. Testing: Compile-tested only (CONFIG_XDP_SOCKETS=y with -Werror); not
   triggered at runtime. By inspection, setsockopt(XDP_UMEM_REG) on a
   multi-page range where a trailing page is unmapped or read-only
   (pin_user_pages() passes FOLL_WRITE) results in 0 < npgs < umem->npgs
   and takes this error path.

Thanks,
Hu Xinyao
