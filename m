Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815046;
	b=rUo9fOuya3yIq18TA5aARu9vBelfA97DavIq49UIDF9if+JxOEEb7pzH9h1q3Z5OFcZU
	 LUvDDKkrK3sQMWi7AxZ+DMMA7nPsEwy7KeNaKP+LXK1VkSKsxDueJwlts+ZMQuBfeX5Hz
	 8bzvBtmJR+lL8tn/rYNTA55Ha56ORhR81QJ3zxX8glzci+ByA7d15ECxjBS9bSlnIBgo8
	 xZVX8vQTIMoVSuBvVctf8R394aFMLNDVF56mbsT6FCTemRETu2bp4RhCXJYuOHLoLfTX9
	 uKCEtWr2n8nIyorA3/heI6NAFXc+ViGRxWMX6mKWNytFRMXxw5SUbkN0ggZECH9bDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815046;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yAdl0kmfhepBdJC2QBCqaEtKl0KDRjMXxgwypD54qS4=;
	b=WfNjoYpwpIP4pD3U79ZLE71kGK7yNknCQg1j1flnjFHUxRxFxl2/QNbII/rZSWbGhFYS
	 UEtHX+an1a3QRLEVKaQoYoQuVAE/LJagS+2L63mhJAEbKvwYhXz+fdGFR2OTrxaDCin0z
	 k58NBl5kSYF4TFH1FvCkAwdm2WrudJLoNS2YaAcE1c1iTfmG3vKpJ2T0TEUNqiSF6jY6J
	 WKKJvR5SEWknVBobYFdi4zJR9BJQtYdNiMJXLL6htTO22A563J6yDf5jopAarLEnRkKej
	 XOw8DI8SLwaV5ZaRC97c+UicIdvXLNbBHsjUVi4DmtcGKffipGfHoSxnUgN3fyW8ePg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=W3lT7Ds7;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61E98606A31F;
	Fri,  1 Jan 2027 14:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=W3lT7Ds7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=W3lT7Ds7tMpnbcatIa7WYnt41yv23IMZAQPQrO8FBA1+YFdTPiZJ/KtmPu30FXZHdOkNpE3Z95l2p
	 2Lq92MOGySLu1JPsF7yWSjPMGiraQLbRdortCZRXYfv1MRd1DJvOUJHj6OGPqAR2fRt2Jn+PwjwPTQ
	 PxV5x/gofTdmobLk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b37bd3ab91-97e86;
	Fri, 01 Jan 2027 22:50:41 +0800 (CST)
X-RM-TRANSID:2ee56b37bd3ab91-97e86
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b37bd3fbe4-1e6c9;
	Fri, 01 Jan 2027 22:50:41 +0800 (CST)
X-RM-TRANSID:2ee76b37bd3fbe4-1e6c9
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org, qmo@kernel.org, daniel@iogearbox.net, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, shuah@kernel.org, davem@davemloft.net, kuba@kernel.org, hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, danieltimlee@gmail.com, gyutae.bae@navercorp.com, siwan.kim@navercorp.com, hi@tychen.cc, yana06070@163.com, martin.lau@kernel.org, mason@kernel.org
Subject: Re: [PATCH bpf-next 2/3] bpftool: Add 'before' and 'after' to TCX attach
In-Reply-To: <54bb453ff49f1f2531167aaf4bfdb42aecc2d715c375d720938d4f7107992f6d@mail.kernel.org>
References: <20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com> <20261230075058.e221eceb261d1f51.tcx@cmss.chinamobile.com> <54bb453ff49f1f2531167aaf4bfdb42aecc2d715c375d720938d4f7107992f6d@mail.kernel.org>
Date: Fri, 01 Jan 2027 22:50:39 +0800
Message-ID: <20270101145039.03a4e2dd84e22c77.completion@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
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

> This isn't a bug, but could these two spots use compgen -W like the
> neighbouring cases in the same net attach block?

I tried compgen -W in both places. All 92 mock completion tests
gave the same results. ShellCheck reported SC2207 for the two
unquoted command substitutions in the array assignments.

We only need to match "prepend", "before" and "after" in the first
case and "id" in the second, so I kept the prefix checks in v2.

Thanks,
Xia


