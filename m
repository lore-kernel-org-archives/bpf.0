Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642979;
	b=45h1lkXREuiXfLe56TpJE3rtWR0CkWTRXlSEHqTHqJndyrR55yylTKMs0tBc8Nql+HHs
	 07OleaLjdSvDW7s4zrnwxEbmrOEZmPXPzNlzaBlbLFbpKmlEY5sKIlCs3bo59QMbFKqd3
	 izfCJ5WD1R22bIGad5kf0X8NS4IWWyyurMG4JgCabUc+dU/wnR8WQRsBenYx4fmA6e2/a
	 ukqyvPjT7hniAyE0a7XGzdTaqU8jS9tJ2bdw1maTDoYOpIL9ddBw+Jwzze6iONGmh9Jrv
	 G2lmyspyYB1fpS1bz4kUoAfOtHL/pToSvv+Mz5/BTv7a1mvA8W5ovsdInJYThYTCqKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xfsT1LvQP2I1xOj6uCqWtlBHtg30+om9+Ub9WzOSvFk=;
	b=g9Df29k+8J1yVPitRo2xj0JypfiFgxElMuckHE84gk3lgel+YfU7oUEGryn6t0Fs69Pd
	 2pSQ7EEo/qfmwSVRpqR39R8a+cb1hRsExPUdJgMaLSGq0rhZTdIzJ3gQNBiIScxA9lbcm
	 RPRwmf/frM7PU0WqwoKfMHS3FP914upv7Y5gMZpZHYiIJ9rfEhUGtHd0OVlkuItvk58EW
	 vy7xUTNn2f0ZNeuFycldDggY8rHGEYRT7cUdU5XuBwKmZGzNp4B5nXWkAZ5lQGhQk6dEF
	 /o8P1lOSDUpRxYaL5SMeO3nFj7s2UTv7y3sp6y4MEm3vlqRCzuWbVAMwtRVZ5fi9d6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3wKK4rs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B84606A334;
	Mon,  7 Dec 2026 11:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3wKK4rs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76D31F00936;
	Mon,  7 Dec 2026 11:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642979;
	bh=xfsT1LvQP2I1xOj6uCqWtlBHtg30+om9+Ub9WzOSvFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X3wKK4rsifd7JfqMZaLUdBsLb7o42lLyY0xkFDKVwncWKU590Tho4/j9os0Z9jCF0
	 ioasa/u7BXwlHLq4H/1bPaqi/gHp5EtxS1Aft2mU08U82xmuvsxOVRvpXYb74Yii7W
	 SxApWBgD5Rn7Um1fBDNPVqXMisdivHXyU5qjyZ4rMQXb9BBAxK0sIVRoFUz4RTUbRr
	 WZ54Ig8l4EmzsiecKKQXLg0Xmsn2p3E9qlKbc3jzs2/CsXemzhwbcy+XR4FRLWGIoo
	 egT0s9kRcVgrkmrhbkVHjmEzk7sZmOZbYlLDhtyOz1XF01tFvTxUdm4JXXu+2jvajw
	 PDQ7fCRiSsqSw==
Message-ID: <sashiko-outbox-253904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/8] selftests/lsm: add lockdown securityfs test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cai Xinchen" <caixinchen1@huawei.com>
Cc: linux-security-module@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207114433.2340643-9-caixinchen1@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-9-caixinchen1@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:29:38 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/lsm: FIXTURE_SETUP() skips on empty, oversized, or
  errored reads
- [Low] selftests/lsm: write_status() ignores byte count returned by
  write()
--

commit d20d079d564724a091cdfb296d19df58712b19b4
Author: Cai Xinchen <caixinchen1@huawei.com>

selftests/lsm: add lockdown securityfs test

This commit adds a kselftest for the /sys/kernel/security/lockdown
interface and extracts a shared read_file() helper in common.c.

> diff --git a/tools/testing/selftests/lsm/lockdown_test.c b/tools/testing/=
selftests/lsm/lockdown_test.c
> new file mode 100644
> index 0000000000000..885c5fa5091b9
> --- /dev/null
> +++ b/tools/testing/selftests/lsm/lockdown_test.c

[ ... ]

> +static int write_status(const char *value)
> +{
> +	ssize_t len;
> +	int fd, err;
> +
> +	fd =3D open(LOCKDOWN_PATH, O_WRONLY);
> +	if (fd < 0)
> +		return -1;
> +
> +	len =3D write(fd, value, strlen(value));
> +	err =3D errno;
> +	close(fd);
> +	if (len < 0) {
> +		errno =3D err;
> +		return -1;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Should write_status() verify that write() returned strlen(value) rather
than accepting any non-negative return value?

Documentation/ABI/testing/securityfs-lockdown specifies that successful
writes return the number of bytes written.  Returning 0 for any
non-negative len lets the upgrade test pass even if lockdown_write()
returns 0 or a short count.

[ ... ]

> +FIXTURE_SETUP(lockdown)
> +{
> +	int ret;
> +
> +	ret =3D read_lockdown_status(self->status, sizeof(self->status));
> +	if (ret) {
> +		if (ret > 0)
> +			SKIP(return, "%s is not present", LOCKDOWN_PATH);
> +		if (errno)
> +			SKIP(return, "cannot read %s: %s", LOCKDOWN_PATH, strerror(errno));
> +		SKIP(return, "cannot read %s", LOCKDOWN_PATH);
> +	}
> +
> +	/*
> +	 * This also checks the exact status format: get_active_level()
> +	 * only recognizes the strings documented in the ABI file.
> +	 */
> +	self->level =3D get_active_level(self->status);
> +	if (self->level < 0) {
> +		TH_LOG("unexpected %s content: %s", LOCKDOWN_PATH, self->status);
> +		ASSERT_GE(self->level, 0);
> +	}

[Severity: Low]
Can FIXTURE_SETUP(lockdown) turn a broken lockdown status read into a
skip instead of a test failure?

read_file() returns -1 for empty or buffer-filling reads (leaving errno
at 0) as well as for kernel read() errors after open() succeeds.  All of
these hit the skip paths above instead of failing the format check the
way malformed 1..127-byte content does.

Separating open() prerequisite errors from read() errors and empty or
oversized output would ensure a broken interface fails the test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114433.2340=
643-1-caixinchen1@huawei.com?part=3D8
