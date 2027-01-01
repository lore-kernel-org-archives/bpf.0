Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814499;
	b=dzYgCoB8R5N/xu4enYCAwHA/ZnLQOSqW8OKPsGt7RGsBfUtlTdZLprVomatpCuHVZqFi
	 oIEMTN7wZm7NlvM9kue8m9bwDxIQgmwDjMl3jpYmvGALzCbV/YS4h/gAhNoGWtDVyMEIW
	 F/v/3szDnmu3uj8iKsrs4ROekhnqtH8WfmbO+OKiB3lvVAFNGr+ezI1a48rvnt8KPwhrk
	 hhVGpS3tyuFjlEA/QKLy3E1CRDX4eochL+kUHx/SL2dLazUwO/Tti1ySO5T/S017CAuvF
	 0RHl4TUbFimyLuPSUWgnSpok/yhiWNQuQSkZk0C52Qh9ccWPvXa8a1s1v2Nsk1sw03A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814499;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=P0403AGWklngkiBxn7LWVWJ+HHYwRXVCLLpxtJRV4JQ=;
	b=301rdFKAZYltqUwarkMKUP+6VSD/tm/a0QyfjOqtXfKzeEO0dvJ5mpqZ6HoIRXzLRJfC
	 mAO1VTjaXJ1EA991yZ1F7S0s1EUH/0FE8GmKECMrM2ALBBP/xKCPwA9ME4zZb+CaRC567
	 bCZYOn+fYaCKzRGh5v4Zbmbh5FmxYVdswp9/XlvtPBO1/H5Q3RS+STva4HuuIYNDsxgms
	 uEz9h8NIw99nFY349IDZSuliFoil2X7gL32/QrgfIfoVAfiAsPOd4mpTT4/sbL7DKqHE0
	 QpAp9bPJswWBga01JZedgISaQ5rYqq3k3Ei7cHvMKWfn+2058DrJJ60WemshJfnCZpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eYvSEA++;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F000C606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 14:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F000C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eYvSEA++
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=eYvSEA++gOSPucVHhHBob82SMIRTpKtT9C26S81ne8AI5cktW6V2nEYryAMsmhIqbuvbCqJEU8ve0
	 c+drgVvC/PgwxvGhdJ17u3Pn8dPZ8PVILfrBvhijfkQFGzCLLtKY3/GfenXP+NiL181G4fbCTbX1fa
	 jXeuvFPx+Oa0iXaA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b37bb19ff9-9c938;
	Fri, 01 Jan 2027 22:41:34 +0800 (CST)
X-RM-TRANSID:2ee76b37bb19ff9-9c938
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b37bb1dbe0-97a45;
	Fri, 01 Jan 2027 22:41:34 +0800 (CST)
X-RM-TRANSID:2ee46b37bb1dbe0-97a45
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: Re: [PATCH bpf-next v2 1/4] bpftool: Reject empty keywords in net attach and detach
In-Reply-To: <sashiko-outbox-294727@kernel.org>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com> <20270101124819.822fd55ae1d04112.empty@cmss.chinamobile.com> <sashiko-outbox-294727@kernel.org>
Date: Fri, 01 Jan 2027 22:41:33 +0800
Message-ID: <20270101144133.03a4e2dd84e22c77.sashiko@cmss.chinamobile.com>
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

> Should empty strings be rejected in is_prefix() itself instead of adding
> per-caller guards across net.c?

I tried that and ran into a problem with JSON batch mode.

  printf "%s\n" "prog tracelog ''" | bpftool -j batch file -

On 204d9a62039b this returns a JSON error. With !*pfx in is_prefix(),
do_tracelog_any() calls usage() while the batch object is still
open. jsonw_destroy() then hits its depth assertion and bpftool
aborts.

"prog tracelog unknown" already takes that path. The change would
make an empty argument take it too.

> Leaving is_prefix() unchanged also leaves the same bug active elsewhere:

Yes, v2 still accepts "net ''" and an empty flag in "cgroup attach".
I kept the checks in net.c for this series. I'd fix the batch error
paths separately before changing is_prefix() for all commands.

Thanks,
Xia


