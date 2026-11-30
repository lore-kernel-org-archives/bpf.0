Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050412;
	b=pFs61e509t1ChJT9Nahft/sjutlPxbABAM3IKDMjHsPMGsqiPjjCBHRnExgJNv92DgF8
	 B5c0RfIRVbyIPvjYLtTf98+VNmntysekkR++xcOQBxKRe1cwOh0gH/ezDzXhGVpAKXauN
	 gd8KDy10YtYHtMFnJfGR7EzPFGLSrFa3BzpfVQesjdtkc9JwfXPXbQBTEkcMb3YxL/JqZ
	 0QFcluTkuAKhPxnBHvCC7ZzKCqOFi3UonDmHwfpQsLVJvw8mKRktBEFwgkSh55pA2TiKS
	 XXbe3/CG/VPUgIX4+/chs4tpdekTEF0VKJnOnBMdq0XKM2PW1aiAkVPnLQieUmqp2Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050412;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=2l0g2dALRAe1JLCs7TRAErEU1W41oeyejmkpjiw8jcQ=;
	b=A2MhZusN7yj5LbXh6w9h8OPR3P1+gDNZgPw3PbljVtJZ20jo1Pb1m8mhlihAozIu+YSb
	 aTUr121+NLJGo2Uyrp8GosZ4SfoJIE/9ENLLPZnYE1GHp0Mqvj+D0ehM9wuWjHHrcVAL7
	 UYouy6+Iq+NTYZnOOyXEJWcvfCLlJVkbq3/YhC0CSkgJWASHMTRQJGmHbzQPCiu/e9N/P
	 BxmxE8MCdiosxHuD0ZTv9AAR4l3q1JnuUMhZrdI6umBRMS61mrzCe7bf7SLm3xGOGzCGs
	 7QZEarDTuVVnU+nLoph45wWWEilQaDX+oVKD7DxVC6RFVV2XzW6C12AzFwm4l5Op+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b="Po9LIN/U";
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBC4606A33A;
	Mon, 30 Nov 2026 14:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBC4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=Po9LIN/U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Message-Id:Date:References:In-Reply-To:Cc:
	To:From:Subject:Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=2l0g2dALRAe1JLCs7TRAErEU1W41oeyejmkpjiw8jcQ=; b=Po9LIN/UQft4egCDy4tXmhF9Uj
	ySBdf4QmvsQinJJPZczH9HI69CW1+PMS/Tscm3ng8lKTj35OwsMPfj7izFOtE/JHDkoWYEvA+z/Ty
	7rnYPO0LYqsru1k6+i8ZIVvbtZIc1XcyaWfMFBfTO53oFefaGHajc4cI3baDEHRUTCL65yTVIYwFL
	WQ2pT+3H+P8PX0QjdhHcMp8dOJL89x8HoCdOKu2sCagYt9o7JFYmnquEFAKZUGfWFEK7/kyGuJzx7
	mugcbTXobPKNnkUUeluAxr8JJQdXYMy8asuX7XwAk1djqVtkzpc0B8FFl1BWovne+nUXow0FS+epL
	wnP77IwA==;
Received: from laubervilliers-658-1-215-187.w90-63.abo.wanadoo.fr ([90.63.246.187]:16800 helo=archlinux.local)
	by pf-012.whm.fr-par.scw.cloud with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <nicolas.bouchinet@oss.cyber.gouv.fr>)
	id 1xY2kv-0000000FHdz-0Ct8;
	Mon, 30 Nov 2026 15:53:24 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 8/8] selftests/lsm: add lockdown securityfs test
From: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
 paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, 
 kalevi@kolttonen.fi, maguicai@kylinos.cn, 
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, lujialin4@huawei.com
In-Reply-To: <20261130082914.129495-9-caixinchen1@huawei.com>
References: <20261130082914.129495-1-caixinchen1@huawei.com>
 <20261130082914.129495-9-caixinchen1@huawei.com>
Date: Mon, 30 Nov 2026 15:53:11 +0100
Message-Id: <179605039107.14142.2154985648258450166.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3352;
 i=nicolas.bouchinet@oss.cyber.gouv.fr; h=from:subject:message-id;
 bh=cVUTXehwEAZ9Z/tBCLFI06olO17xOIwIIE7iZxzSi74=;
 b=owGbwMvMwCU2peIRu9mVXWKMp9WSGLJ5e+/5xcsoWh2pzXH7fCW1+MmTIDep3p0LRG6c2FHA+
 b7z8KLpHaUsDGJcDLJiiiyb3M71zc5VfuTyu+0gzBxWJpAhDFycAjCR+dGMDBdVq757tOlPi7Gv
 MUiVTNfOCf6dmeh74nXhWw6N06w33jH8FZ4UdTdoscmli+tTFyq0Hra94TP30NfrInseLH0VOaV
 dlwcA
X-Developer-Key: i=nicolas.bouchinet@oss.cyber.gouv.fr; a=openpgp;
 fpr=FB48DC6D172A3DE30BA94B0DA548BF06BE454ED7
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: nicolas.bouchinet@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: nicolas.bouchinet@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

On Mon, 30 Nov 2026 16:29:14 +0800, Cai Xinchen <caixinchen1@huawei.com> wrote:
> diff --git a/tools/testing/selftests/lsm/common.c b/tools/testing/selftests/lsm/common.c
> index 927dce4f04cb2..aa01203a65f9c 100644
> --- a/tools/testing/selftests/lsm/common.c
> +++ b/tools/testing/selftests/lsm/common.c
> @@ -50,23 +51,51 @@ int read_proc_attr(const char *attr, char *value, size_t size)
> [ ... skip 38 lines ... ]
> +	 * filled buffer means the string did not fit: no room is left
> +	 * for the terminating NUL.  Fail in both cases, like the
> +	 * previous read_sysfs_lsms() implementation did.
> +	 */
> +	if (!len || len == (ssize_t)size) {
> +		errno = EOVERFLOW;

EOVERFLOW is not correct in this case.

>
> diff --git a/tools/testing/selftests/lsm/lockdown_test.c b/tools/testing/selftests/lsm/lockdown_test.c
> new file mode 100644
> index 0000000000000..d9f8696a687bc
> --- /dev/null
> +++ b/tools/testing/selftests/lsm/lockdown_test.c
> @@ -0,0 +1,272 @@
> [ ... skip 137 lines ... ]
> +		TH_LOG("unknown active lockdown level: %s", self->level);
> +		ASSERT_TRUE(false);
> +	}
> +
> +	ASSERT_STREQ(expected, self->status);
> +}

Not sure this test is worth-it as stand-alone. Although, you could use
this simple pattern with static strings to test current lockdown level
in your other tests instead of the current `get_active_level()` function
and it would be sufficient.

An easy way to achieve this is like in lockdown code is through an enum,
with NONE, INTEGRITY and CONFIDENTIALITY + an array with matching
expected strings for each enum value (i.e "[none] integrity
confidentiality").

Your `get_current_level()` could simply be a for loop iterating over the
array + strcmp and returning the index matching the current active
level.

Something like this :
```C
enum lockdown_level {
	NONE,
	INTEGRITY,
	CONFIDENTIALITY,
};

const char *const lockdown_active_states[CONFIDENTIALITY + 1] = {
	[NONE] = "[none] integrity confidentiality",
	[INTEGRITY] = "none [integrity] confidentiality",
	[CONFIDENTIALITY] = "none integrity [confidentiality]",
};

// Replace with your file read.
const char current[] = "[none] integrity confidentiality";

int get_active_level() {
	for (int i = 0; i < 3; i++)
		if (!strcmp(current, lockdown_active_states[i]))
			return i;
	return -1;
}
```

Thus much of your tests could compare to the enum value and not against
strings. Keep those tests concise and simple.

> [ ... skip 29 lines ... ]
> +	ASSERT_LT(fd, 0);
> +	if (errno == EROFS)
> +		SKIP(return, "%s is on a read-only filesystem", LOCKDOWN_PATH);
> +
> +	ASSERT_EQ(EACCES, errno);
> +}

We should be checking that the lockdown securityfs file_ops are working as
expected (read works, write works, ...).
This test checks that the file mode and capabilities are working as
expected and this is really not in our scope. Please remove it,
including `has_cap_dac_override`.

> [ ... skip 34 lines ... ]
> +	if (!strcmp(self->level, "none"))
> +		next = "integrity";
> +	else if (!strcmp(self->level, "integrity"))
> +		next = "confidentiality";
> +	else
> +		SKIP(return, "kernel is already at the highest level");

You should change it to "lockdown is already at the highest level".

-- 
Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
