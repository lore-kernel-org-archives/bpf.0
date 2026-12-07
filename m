Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642388;
	b=U6G7ADZ3Pbfgw9R0gEfggsQRHHVz8Qs8W2a1XLEppbMSvXbi5WqtbfdYEeOTwDJLEfzf
	 F0hal9padQ+gfllX3p9gAOlWEoI8CB4RMlav+19lcA8E5ToHA3QRON4ZssTDliEifgQ3j
	 CVpJUGfxuQcLvU5EVJxfm4KlDrIKHAipE8pd/3QMafZ3xsin3fds95ITxskb+dOMXUyy8
	 uWg9KCTGqvMvM3DatNyJu0+QAUfdYFPuUcnLTlVLC81cJ/xeFdE342tWooL6QmlghJorY
	 7i5oyBoCOOODCT0aPjheq0z3zYc2qE8qhu6VAUxrA1DTJeA8Mwg6hIEWe4fp5hNHgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642388;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hxK9uXErWeIATzYVp3UKGlPsCThzUVVauDPOIyrZO9I=;
	b=JQLOxRgmY722bnFXkdpU6ehsszT7KoHjczcLEINehItnCd19zbqiZeiYCRi1sYumYzQo
	 IN2oGvu79PAncmtXRJN3G2hwzImBgkIfJCqbZvXmGSlHC2kme72P3iKgMO4zCSEqXmz/4
	 H0+uQpXc+jYLnnjxeily0tFHZF8lMJiFe8VLohfiChNiwvbznGHH8NlbYsRqJ4UKhufGJ
	 8tY9sFGz241GBllF5jo11vHStehXobEKNizTkZ+tiKba5LMGbXSJmgmOIMnCaIKAvAaZ6
	 sNjAWJrlKA24y4g2SsqYpwFG09v45Mc0xOQBzZA3vWqgEvIzR985v3j+mPj1+MGW9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSL+PVFW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D89A606A333;
	Mon,  7 Dec 2026 11:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSL+PVFW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D75F1F00A10;
	Mon,  7 Dec 2026 11:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642388;
	bh=hxK9uXErWeIATzYVp3UKGlPsCThzUVVauDPOIyrZO9I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSL+PVFWrOpJstL8v2yvF4gEyrpqKSinfAkWqrw4wpIyt7pc+EAoFeLWiyiw+dzae
	 1penYdJQxUFA894YHn0IYHCkKM3foyGuy2xJPRz/HZqkXnnFPem68DjZ6HRf3pKHBF
	 pL8YZ+IHRDeHG3tnHH8hgEptBN7bjfo2uq0kbAYjZKE9hZiCvZJsZ68bt73l0bImfZ
	 En4gBa36O6F9lX8uGxV13IovYJV+OxtTOCjV3GYBkOLk4HYE4b+V6Das8Bxft5w2qt
	 3c6DW5pnNVHjlK1W6+1ZmBOOcVQstiHpaAFqk3dgnp53PNlf+7b3FR1QS+wF0Fg1vj
	 CEccZwsSaA9qw==
Message-ID: <sashiko-outbox-253884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cai Xinchen" <caixinchen1@huawei.com>
Cc: linux-security-module@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207114433.2340643-5-caixinchen1@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-5-caixinchen1@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:19:48 +0000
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
- [Low] lsm: security/lsm_audit.c retains unused linux/security.h
  include
--

commit 607c2ef6e264d8cd0240364c55ea16646ef558d8
Author: Cai Xinchen <caixinchen1@huawei.com>

lsm: remove unused lockdown audit data

This commit drops LSM_AUDIT_DATA_LOCKDOWN, the u.reason member of
struct common_audit_data, and the corresponding lockdown_reasons[] case in
audit_log_lsm_data().

> diff --git a/security/lsm_audit.c b/security/lsm_audit.c
> index 955b2e7b2c8e4..4b653edcb77ee 100644
> --- a/security/lsm_audit.c
> +++ b/security/lsm_audit.c
> @@ -393,10 +393,6 @@ void audit_log_lsm_data(struct audit_buffer *ab,
>  				 a->u.ibendport->dev_name,
>  				 a->u.ibendport->port);
>  		break;
> -	case LSM_AUDIT_DATA_LOCKDOWN:
> -		audit_log_format(ab, " lockdown_reason=3D\"%s\"",
> -				 lockdown_reasons[a->u.reason]);
> -		break;
>  	case LSM_AUDIT_DATA_ANONINODE:
>  		audit_log_format(ab, " anonclass=3D%s", a->u.anonclass);
>  		break;

[Severity: Low]
Can #include <linux/security.h> also be removed from security/lsm_audit.c?

Commit 59438b46471a ("security,lockdown,selinux: implement SELinux lockdown=
")
added that include solely for lockdown_reasons[] in the removed
LSM_AUDIT_DATA_LOCKDOWN case, and nothing else in security/lsm_audit.c uses
linux/security.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114433.2340=
643-1-caixinchen1@huawei.com?part=3D4
