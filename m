Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025687;
	b=OgFqGVFfXlt2QYywmxtgJO2iiJclZRUcm+jFJZWUYO+6XEiiIVB/ANURfMe/vkVA7V8X
	 BCIyeEbwOznMFMEluVaswt8u8FiDyZP9xmRj9MDAEMuB/TX05rKl+AQ70KjR810FXcuHd
	 kMc7XqbqJoDH5S3ags80kUaTCbbUDAC2hFJ44X7TAWVsHw99D2asrnYk0yxPgyATDYDkK
	 dYMtMHU139ggDZgjCpIOAMszBVLkbvOFwh2Dm/tjlpBzOjKZU89FiDXMfTT6JWFQLbVf3
	 Dqh8SRAJaeOMEDrTxqlRS2xtFhqQfFxK/gZ4sMomZvrKxNzPGtOurQGrGbJpy3gfI1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gkIObuTAtbSPiPqoxLeIbbX94/k5mUr8GpDHfugijUo=;
	b=BnklJ72U6T/IU44Sh0/BRbBxJpnvSnXEi/vNeOJVIuWT5dIR3Y5u4Ak94TFxmcy1zmSP
	 4WOvEQ1ALEfNZASYE7+a6BEDdDHtG1ZEOalxKFj0gi8pZivyzqrSStv3RBT0/Vlrx5uC7
	 39FHTBRUcvu8Ropa7Vqoj58/4uWeYQ0EgGYnPoBa4dSnELnXgo6Px0JCvtMB0tup8M01T
	 LffRvn7uB6hV8I4ViXwLvnDqWQycliMuZTJGOy+oaKggpOW+SIrN7b2HVk8nSChbt+/m8
	 R8CyZ+767vg6dt1GSlzBvLfUZr/vxrC9AzfqZ5BRkRmNNBCG2jL2jeeFTIWIhE/25sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrLNtYgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F43606A320;
	Mon, 30 Nov 2026 08:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrLNtYgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE46B1F00898;
	Mon, 30 Nov 2026 08:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796025686;
	bh=gkIObuTAtbSPiPqoxLeIbbX94/k5mUr8GpDHfugijUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrLNtYgfpXgLc4tPJ2yZodUMgyczjPrpzRNfmUubiPVLq/Lt4XdqVEtRVFUNWPZLm
	 dEZum2wWJX8svQmGVDBJyCzhSyASwcVYK2apNCFr87epG+rGAQ3QxENiiCJ0P8aI6W
	 SVX0NA8xQbyd8b21HxDd7SPJnYH4q4TkNcGtECQkJO4KcmCRMRc8JqHHBj8jPnHQHE
	 hq/O9IrIV9GngfrPOvJAwEuQJt4Bqqytw4M+z7zFMso+A1H/Gt/uzpNQO4YFDzn7e4
	 YL0uL141iS/Vva8Wipx7pl059n62smpYIKjPhP1LWJq/oV8NxOWEfu9qXd23Trz4Hi
	 TaiuPDoWKzHKA==
Message-ID: <sashiko-outbox-240647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/8] lockdown: select SECURITYFS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cai Xinchen" <caixinchen1@huawei.com>
Cc: linux-security-module@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261130082914.129495-4-caixinchen1@huawei.com>
References: <20261130082914.129495-1-caixinchen1@huawei.com>
 <20261130082914.129495-4-caixinchen1@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 08:01:26 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lockdown: missing Fixes trailer for missing SECURITYFS Kconfig
  selection
--

commit 70ec9e14c2ab0c4dcd54d797747fb08ffed9d75d
Author: Cai Xinchen <caixinchen1@huawei.com>

> lockdown: select SECURITYFS
>
> The lockdown LSM exposes /sys/kernel/security/lockdown, but it does not
> select SECURITYFS.  If SECURITYFS is disabled, securityfs_create_file()
> returns -ENODEV, lockdown_secfs_init() fails and the LSM framework logs:
>
>   failed LSM lockdown core initcall with errno -19
>
> while the interface that the LOCK_DOWN_KERNEL_FORCE_NONE help text
> presents as a way to enable lockdown is missing.
>
> Select SECURITYFS like the other LSMs that create securityfs entries
> (AppArmor, SafeSetID, TOMOYO and IMA) already do.
>
> Tested-by: Guicai Ma <maguicai@kylinos.cn>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>

[Severity: Low]
Since SECURITY_LOCKDOWN_LSM has used securityfs_create_file() since it was
introduced without selecting SECURITYFS, should this include a Fixes tag?

  Fixes: 000d388ed3bb ("security: Add a static lockdown policy LSM")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130082914.1294=
95-2-caixinchen1@huawei.com?part=3D3
