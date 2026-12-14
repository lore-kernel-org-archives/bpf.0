Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262473;
	b=2RFdn7q1chCAXX1TzSs/hJt8oLZ4KS+QUgC307ZgMoFVUIOpkox7u7fFDpjCRCkCX/cS
	 v3L2TylUBA/Lu0UBIOqot8pV7Toc0b9tYuamjgdmkYSV8DiORLKH4l9c26C/UfWBAVUHf
	 JE82micPiDi+IHYg//r4t/3R3NXuoQi1OGtfmtfCvrnCX+Ztmiii5GR522lKK+Wq4RAoM
	 4kwk9O7XbMtLBnmcran9Yqro/sjCrEzfY+TMHUUNItc6P1BIs/73yPDSStlG4TzUx0ji7
	 SJwquDuS14QRKcIYAk2LKffR5UlLTPxKEcCiA3nDnSH8CurKLMeIK/dXlrh2rahGoOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262473;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=UY3xj0Lj5SfUT2dDyXbnx9wvCtDMLt0aIDZnGHB26FY=;
	b=QI20dtb58XXrBtR9hyfbY2ZFtpJ83uwy8oXyfcjD8tUVx0tCNzjN0gCZ2akjtYxuUNdb
	 /avsZ/ogjkF6vAsex8VJb/+0mxJHr91ASVuF6kScpshcZRBHvRgGDVUSu/M6Nc/BxP6/y
	 WsSL4kTv+7No+1FPSoZePpZPx06MTZXAcfLTo+wvp4ube/Bb2ppB8w36Y/zuqqzA+XZ11
	 tVQeB08kylDVAoAY2Z34iQrMT+8IYclowVyngTo0QPX9YRyznujcsiY6uysSW9d1YcxX5
	 B1c/+UX8ELSE0CnFFQOMdxon5SVrb66ANF/T8dCsiSDmigyGs2IPSidNCDmMIKZYW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=C3yLfzd4;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE867606A31D;
	Mon, 14 Dec 2026 15:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE867606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=C3yLfzd4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Message-Id:Date:References:In-Reply-To:Cc:
	To:From:Subject:Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=UY3xj0Lj5SfUT2dDyXbnx9wvCtDMLt0aIDZnGHB26FY=; b=C3yLfzd4SU+31zPeb0lAGKIlIn
	ZWeDFdTurRn3nKehSDC9Mbrlc9lA16cfzEXrkDC2ZSAaSn2dPkhtKvB1Hu8kDQZSAb3qxyemnw7Ce
	HL10VDYbAmcGMxAYhp5HxNz2il9Hiu2T6F8nsinSyciWtC8KkBeyEnStFgNtpLnkTp52RoRbrzZkK
	+sz3u7gxReC0CL1xTSkIwCYBLQ5x7GjytjVmgMHJj38VQtHuswsJhM18/hUxgYAhQpRhX1Lobx9Ao
	l/bfYoHFwwH6ivEL4VulBEoYWZvEv6R8TBl94IcJzanSLM1GBQAZCachAMsLE0ZmiQXuS2XEIuY+Z
	bTshg8fQ==;
Received: from laubervilliers-658-1-215-187.w90-63.abo.wanadoo.fr ([90.63.246.187]:39965 helo=archlinux.local)
	by pf-012.whm.fr-par.scw.cloud with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <nicolas.bouchinet@oss.cyber.gouv.fr>)
	id 1xd84G-00000002PSz-48up;
	Mon, 14 Dec 2026 16:34:24 +0100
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
Subject: Re: [PATCH v5 8/8] selftests/lsm: add lockdown securityfs test
From: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
 paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, 
 kalevi@kolttonen.fi, maguicai@kylinos.cn, 
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, lujialin4@huawei.com
In-Reply-To: <20261207114433.2340643-9-caixinchen1@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-9-caixinchen1@huawei.com>
Date: Mon, 14 Dec 2026 16:34:15 +0100
Message-Id: <179726245502.18249.10059870315159407014.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3072;
 i=nicolas.bouchinet@oss.cyber.gouv.fr; h=from:subject:message-id;
 bh=4AYhq1yA+r8nVO2IPxYvqsotx1OGz7qDMH1b6bn/l68=;
 b=owGbwMvMwCU2peIRu9mVXWKMp9WSGLIVeKqMRfjUt336GVX35K7Aw7myq96c5Xj1uV6MpfS/P
 fuWlwEJHaUsDGJcDLJiiiyb3M71zc5VfuTyu+0gzBxWJpAhDFycAjCR5QEM/xMOetRtEpe34c+v
 MFr6qHFFAdv341+9L+5eEdn/d9fbH2GMDN3FRjdOFlltflfVZ3F5Ua5G2gHWJU1Wu0xPPG42F6i
 KZQUA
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

On Mon, 07 Dec 2026 19:44:33 +0800, Cai Xinchen <caixinchen1@huawei.com> wrote:

Hi Cai,

I'm sorry I didn't have time to review this last week.
I think this is going well, I still have few small comments though.

Xiu do you have anything else to add ?
Paul, would you prefer if we move those tests in a separated directory
or is tools/testing/selftests/lsm/ fine with you ?

>
> diff --git a/tools/testing/selftests/lsm/lockdown_test.c b/tools/testing/selftests/lsm/lockdown_test.c
> new file mode 100644
> index 0000000000000..885c5fa5091b9
> --- /dev/null
> +++ b/tools/testing/selftests/lsm/lockdown_test.c
> @@ -0,0 +1,202 @@
> [ ... skip 39 lines ... ]
> +	[LOCKDOWN_NONE] = "[none] integrity confidentiality\n",
> +	[LOCKDOWN_INTEGRITY] = "none [integrity] confidentiality\n",
> +	[LOCKDOWN_CONFIDENTIALITY] = "none integrity [confidentiality]\n",
> +};
> +
> +static int write_status(const char *value)

Could you name this function `write_lockdown_status` to keep it consistent
with `read_lockdown_status` ? Same with other functions.

> [ ... skip 14 lines ... ]
> +	}
> +
> +	return 0;
> +}
> +
> +static int status_writable(void)

The function name makes me think it is a boolean
returning function and thus the reading looks weird :

Is status_writable ? yes -> error :

```C
if (status_writable())
	SKIP(return, "cannot open %s for writing: %s",
	     LOCKDOWN_PATH, strerror(errno));
```

Could you invert the return values so it makes sense when reading
conditions (or invert the function name logic) ?

> [ ... skip 24 lines ... ]
> +{
> +	errno = 0;
> +	if (!read_file(LOCKDOWN_PATH, buf, size))
> +		return 0;
> +
> +	return errno == ENOENT ? 1 : -1;

Why don't you just return errno in this case ?

> [ ... skip 12 lines ... ]
> +	ret = read_lockdown_status(self->status, sizeof(self->status));
> +	if (ret) {
> +		if (ret > 0)
> +			SKIP(return, "%s is not present", LOCKDOWN_PATH);
> +		if (errno)
> +			SKIP(return, "cannot read %s: %s", LOCKDOWN_PATH, strerror(errno));

I think you could just call the second SKIP if errno is set.

> +		SKIP(return, "cannot read %s", LOCKDOWN_PATH);

IIUC the only scenario where read_lockdown_status returns an error
without filling errno is the following :

```C
if (!len || len == (ssize_t)size)
	return -1;
```

The error message does thus not seems to be appropriate.

> [ ... skip 43 lines ... ]
> +	int next;
> +	char after[128];
> +
> +	upgrade = getenv("LOCKDOWN_TEST_UPGRADE");
> +	if (!upgrade || strcmp(upgrade, "1"))
> +		SKIP(return, "set LOCKDOWN_TEST_UPGRADE=1 to run the destructive test");

It really doe not seem common to send environment variables to selftests
to avoid them to be executed. I think I prefer the previous approach.

> [ ... skip 33 lines ... ]
> +
> +	ASSERT_EQ(0, read_file(LOCKDOWN_PATH, after, sizeof(after)));
> +	ASSERT_STREQ(self->status, after);
> +}
> +
> +TEST_HARNESS_MAIN

Best regards,

Nicolas

-- 
Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
