Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476865;
	b=PC8zVc2RcIat5y6tZMIezgPjeDz2DfmNWV7NjfKVEHrc6vey/WGnqOfqrFKHSe0dYz4b
	 ZLhBzCkG74oeVgBOH0gpySrrp6VRgJXLjebOWRdvem1A0CHfp3cVHhftAilktuW7h4Q3C
	 G1erDqjnon1nVtmUSXB+JdBgfhfTJM9yrCZHlzn0s1S4ZRulLJ3vMfwbet4l92EPqfJ9D
	 c9ftRbdcJesYWzvliZu4zTnXy/GFjCYoZqj7XFIMxKeq2CYR0HmjyTae7QwDdlh4tRYXi
	 NDhCL3tae0FXl4ZoKu/dn/sJO19cmkXJJUupkmNvn50Y5z8Vg5mSrxluHVYi+wR/W3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476865;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Io/UZq6SJb1BXYO6dDniI29iyImbReo2p9I3gTQ0FbI=;
	b=D11bCIdWwPagwiInL80XL75CvhtjAiPgixch0TIky73BmHT6bglk7WMUi0kgey6Y+Hny
	 imOPr3aZ4n67hibxN/ynHxqhTtEHCk724RIw6ET1VAgvtpEsPv/VXch5SoWRbSgSZYFzU
	 yO2nzT9Q1kYznP/ZjRgCaqz8cNhDKVSYvKdgJ4vklEwfgTSqGFLy5dVTWmkA0r14GgT6X
	 rZaqoXvv0/3R2iQyXN1ioF9Up386riKP7N9Kv689X4NbkF3KUYzv4F7dho2Zjs5JPeCia
	 MJuqCo9VC3HpdjSXDi+k8wAvMKjhvxk6OOB3pHQ12ITXRqqTNKnIAd0d5bVtzu/VkVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AxupWzYp;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AF8A606A31D;
	Thu, 17 Dec 2026 03:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AxupWzYp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=AxupWzYpGTnyRvCvBHofv4I+7HIXc+fFkiCA369WRiR5KWo3gKCNA9y4djwgYmFIYbXvf2hhkiWEi
	 3lxZIiVXT8sf5wbUfLeYlVVswaWa2vnfuVqW6aarLdrH7xqbtmqmJ5uSOvR+LitWm3eUvPuY/Ixqur
	 1AjOxcX3JC2T/rxc=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b2351fbade-b71b5;
	Thu, 17 Dec 2026 11:07:39 +0800 (CST)
X-RM-TRANSID:2ee46b2351fbade-b71b5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.44] (unknown[223.108.79.101])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b2351f9512-a2fda;
	Thu, 17 Dec 2026 11:07:39 +0800 (CST)
X-RM-TRANSID:2ee56b2351f9512-a2fda
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, skhan@linuxfoundation.org, tony.ambardar@gmail.com,
 bjorn@kernel.org, tsbogend@alpha.franken.de, matttbe@kernel.org,
 paul@crapouillou.net, thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 bpf@vger.kernel.org, linux-mips@vger.kernel.org, yana06070@163.com
Subject: Re: [PATCH net-next] selftests: net: Add missing system defines for
 mips to bpf.mk
In-Reply-To: <20261216151102.623525-1-maxime.chevallier@bootlin.com>
References: <20261216151102.623525-1-maxime.chevallier@bootlin.com>
Date: Thu, 17 Dec 2026 11:07:37 +0800
Message-ID: <20261217030737.3d51c87e48eeb809.reply@cmss.chinamobile.com>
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

Hi Maxime,

> Trying to compile programs such as nk_forward.bpf.c for a MIPS platform
> fails, as get_sys_includes is missing some MIPS definitions and fails
> with:

Reproduced the asm/byteorder.h error building nk_forward.bpf.o
with Clang 12.0.1 on x86_64. Your patch fixed it for mips and
mipsel (o32) as well as mips64 and mips64el (n64).

Also checked riscv64. The object was byte-for-byte identical before
and after the patch. Build tests only.

Reviewed-by: Xia Yan <yanxia@cmss.chinamobile.com>

Thanks,
Xia Yan


