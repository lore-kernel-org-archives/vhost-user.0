Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202988;
	b=Ipl2TvwqkMk/rOgflt1fHIKuoR7ma9NjAJEAturVqPey3IqZOUDHfg4yvNlp1jNlZZoT
	 YhkA80TdTg5t1Xrz6KKh+tdtotMwQk+32YLIHFoBvpNZOV1IPH1kMojAVYRPfdy5HW8hI
	 CVzVGGKIl5qaQqYfJCbynhhNTMIFd/041c9ZOysv2BPt9QvrrrvHX/YoRVqFxWyAUE+91
	 9b1j4DZZ0fKOJOFK9Iket3jVyXpxLY96mHB7jrvNKgD3nbN9aDHwrfNfL1QIkiqyQt7iK
	 twwolexgqXsZaGozLNXqJk/kBB6HKDqa2xtRSH/vDURXCygYg7mNW1Dwj+PG9dLGBTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202988;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=DM5I+p7cc/C3k6kpEy0r3Fzgbg6Lb3EWmX2G/OZxxSY=;
	b=NenmQ+D/95A324U9ekbiHUATPeY0XUKarpzTmpX5NEVT6fT7i+JisfvVpqzjT+mwQcbt
	 Oi+NSUArE/xgo/btL5ozWdLB15FhAfJvl80AmOKfY6pclJ71xcyYY4/QDVkDD/FWLcZuj
	 zFcStrWDTgqdh5RMbeFeYbcMJ4+I2VjMUaWccG0rR6BWMZjHL/ZtL472XNYwEAeExpSSJ
	 0QnaKEfO8DoEeuvawHWngy74Es6pPxszd/jpe2D+iiZocgbJ3+1Y/MgH2sWDBMwYbEzY0
	 Yr688zbG2g5fr/hrqqnCNEVXViXuTtRfex5H+Vs0aFMZbRg6tbvHKwC/jNBGFYrgpUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bIAFn2ue;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B562606A31A
	for <vhost-user@lists.linux.dev>; Wed,  2 Dec 2026 09:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B562606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bIAFn2ue
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796202987;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DM5I+p7cc/C3k6kpEy0r3Fzgbg6Lb3EWmX2G/OZxxSY=;
	b=bIAFn2uelv41IZoMRzZWfyEYYsgmblrp8tlwHoveowOsGo9nKK1taXDM/WHad+0kNUcWbV
	iZRBGrnWFHjwn6jPVK9KBFIInJk3+rAAHg7ZRH4kfukcppoTaHoXVFmwCt92wc5wShKtxC
	g/5Li+X3r11as7a2FHHkrD/7/8GPer0=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-547-Dui2F4-aNpWQzJS-QmSlew-1; Wed, 2 Dec 2026 09:16:26 +0000
X-MC-Unique: Dui2F4-aNpWQzJS-QmSlew-1
X-Mimecast-MFC-AGG-ID: Dui2F4-aNpWQzJS-QmSlew_1796202985
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso1579227f8f.1
        for <vhost-user@lists.linux.dev>; Wed, 02 Dec 2026 01:16:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202985; x=1796807785;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DM5I+p7cc/C3k6kpEy0r3Fzgbg6Lb3EWmX2G/OZxxSY=;
        b=kKuFKGeU+pBoSZ6TKBSEM1rJM73GnfN6D/jdkNbV7a2p+9q4QEdpeED7l6YoOEbM9d
         JzJ/LaVkFVU/Q663q03WsOm/gH4wWW666kcUaHhdJWS1J8hkJSYUuy2S9NLG3rh1U6TK
         v7MsTCB4PCRtPNpgRtDNkp0EWQVdCigzCum3q9mWvPg2WgAsgpk9vb+d1+BT8qsMJ5o3
         B2YF7iKKW7LSOxc9QZz/ec8ILGavBZKCpf1k78hBzO0axXZUKCh4f+rQZaoltsAnftbG
         QF2tiefPt0GdL/LZvJVD/pwsWTwO1+0+eg5aQwho1KoOlOisLyTtR6GECsYw9JiX8uec
         ncoQ==
X-Forwarded-Encrypted: i=1; AL+hErHnXyQDkbfffiCCaVVhjPxZ8I9+3JSJ3XnQSVO5W5vyLGz2DYHYfw+8iYA3JRSHQAmDFbKn4Xh3ycwN@lists.linux.dev
X-Gm-Message-State: APuU4Z8K7oUcxLTEzQJuz9ytNgBrUYDWRIjCKTWD46wfFAsqtCA9gcdG
	6cgL/J1yBhSY0z8I3EFjmAHoBv7aHMk7LJ0qyOInPI8C+ynj7V5Dixekyztd6HFbIuz6+4jI+Ap
	sbyhE22UII6biLYxqKAokPmwyEVybDDFqsIzrOxHG9FFKUEWaHC5Z1RwlQO5lsdM=
X-Gm-Gg: AZFdTZeSUL0CpPIM5njEcHSEHtKbCf05Dhv9dk7cU6VxSMWg493C91a01aqddUYxEru
	n4YYIuhHRHp7rX++jqbaHeRTb0aAAm/25FMP9GitIrddSpC/qKInF2BbnY72l7Yn80ckba3uZ/L
	UKcPE2jpeeQK+56VamEKGggUAYe1JQ7U+Q03WFuwfG+2ucCKw/TCjkAUamkm1ZJeQrLnthxTR7D
	NxPeodJPijXgWT56RiZB96Fnb9j+wVdTXo/9xjhQ8bqkj3ui8ZwidKurJOeG3yNjkW3zj8MDflF
	mRWN0/VB5Z2P4lroemUEkZcPZMJeJggDYDEjbJwgJd8+Sr35XRdCDAornGEa1YCuXEwiVFt4CIp
	ogUopdpq53ZSgileEAmb03mEvd3soCNIantzwtDiHzZeB7UJ63D3/LS8sg4A1cyQfio2BvKM0JW
	VitGC6nqZr50F0Bg==
X-Received: by 2002:a05:6000:4284:b0:4c9:3c6e:1a0e with SMTP id ffacd0b85a97d-4c93c6e3755mr10152563f8f.50.1796202984841;
        Wed, 02 Dec 2026 01:16:24 -0800 (PST)
X-Received: by 2002:a05:6000:4284:b0:4c9:3c6e:1a0e with SMTP id ffacd0b85a97d-4c93c6e3755mr10152501f8f.50.1796202984163;
        Wed, 02 Dec 2026 01:16:24 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm72963029f8f.22.2026.12.02.01.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:16:22 -0800 (PST)
Date: Wed, 2 Dec 2026 10:16:19 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Changyuan Lyu <changyuanl@google.com>
Cc: mst@redhat.com, qemu-devel@nongnu.org, vhost-user@lists.linux.dev
Subject: Re: [PATCH v2] libvhost-user: honor the offset of
 VHOST_USER_GET_CONFIG
Message-ID: <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
 <20261201151024.544854-1-changyuanl@google.com>
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261201151024.544854-1-changyuanl@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: epA61bKhXMUR6j5fG1vsazRX2sOaR0QyBg5C69X-rT0_1796202985
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Tue, Dec 01, 2026 at 07:10:24AM -0800, Changyuan Lyu wrote:
>In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
>carries an offset into the config space of the virtio device, an access
>size in bytes, and a byte array of that size with the contents of the
>config space (see "Virtio device config space" in
>docs/interop/vhost-user.rst). So a front-end may read any part of the
>config space.
>
>vu_get_config() hands the payload buffer and the size of the request to
>the get_config() callback of the device, and ignores the offset. The
>callback takes no offset and fills in the config space from its start,
>so the reply always carries the first bytes of the config space,
>whatever offset the front-end asked for.
>
>QEMU does not notice, because it always reads the whole config space
>from offset 0. A front-end that forwards each config space access of
>the guest driver gets wrong data for every access at a non-zero offset.
>For example, with a vhost-user-blk export of qemu-storage-daemon, a
>Linux guest gets the low bytes of the capacity in place of num_queues
>and fails to probe the device:
>
>  virtio_blk virtio0: MQ advertised but zero queues reported
>  virtio_blk virtio0: probe with driver virtio_blk failed with error -22
>
>Ask the callback for the config space up to the end of the requested
>range, and move the range to the start of the reply. This keeps the
>callback as it is, so no device has to change. Reply with an error, a
>zero-length payload as the specification says, if the range does not
>fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
>length beyond the end of their config space.
>
>Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config space messages")
>Signed-off-by: Changyuan Lyu <changyuanl@google.com>
>---
>Changes in v2:
>- Separate the get_config callback check from the offset/size bounds check
>  and unify the error path with goto err (Stefano).
>---
> subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
> subprojects/libvhost-user/libvhost-user.h |  2 +-
> 2 files changed, 28 insertions(+), 7 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

